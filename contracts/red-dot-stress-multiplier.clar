;; Red Dot Stress Multiplier
;; Quantifies anxiety per notification bubble across all apps

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u200))
(define-constant err-invalid-input (err u201))
(define-constant err-not-found (err u202))
(define-constant err-app-exists (err u203))
(define-constant err-contract-paused (err u204))
(define-constant err-invalid-stress-level (err u205))

;; Stress calculation constants
(define-constant stress-base-unit u5)
(define-constant stress-low-threshold u10)
(define-constant stress-medium-threshold u50)
(define-constant stress-high-threshold u100)
(define-constant max-stress-level u1000)

;; Data variables
(define-data-var total-notifications-tracked uint u0)
(define-data-var total-stress-accumulated uint u0)
(define-data-var active-app-count uint u0)
(define-data-var contract-paused bool false)
(define-data-var stress-multiplier-factor uint u100)

;; Data maps
(define-map notification-events
  { user: principal, event-id: uint }
  {
    app-name: (string-ascii 50),
    notification-count: uint,
    stress-score: uint,
    stress-category: (string-ascii 20),
    timestamp: uint
  }
)

(define-map app-registry
  { app-name: (string-ascii 50) }
  {
    total-notifications: uint,
    total-stress: uint,
    user-count: uint,
    avg-stress: uint,
    is-active: bool
  }
)

(define-map user-app-stats
  { user: principal, app-name: (string-ascii 50) }
  {
    notification-count: uint,
    stress-accumulated: uint,
    last-update: uint,
    peak-stress: uint
  }
)

(define-map user-global-stats
  { user: principal }
  {
    total-apps: uint,
    total-notifications: uint,
    cumulative-stress: uint,
    highest-stress-app: (string-ascii 50),
    last-active: uint
  }
)

(define-map event-counter
  { user: principal }
  { count: uint }
)

(define-map stress-leaderboard
  { position: uint }
  {
    user: principal,
    stress-level: uint
  }
)

;; Private functions

(define-private (calculate-stress-score (notification-count uint))
  (let
    (
      (base-stress (* notification-count stress-base-unit))
      (multiplier (if (< notification-count stress-low-threshold)
        u1
        (if (< notification-count stress-medium-threshold)
          u2
          (if (< notification-count stress-high-threshold)
            u5
            u10
          )
        )
      ))
      (raw-score (* base-stress multiplier))
      (adjusted-score (* raw-score (var-get stress-multiplier-factor)))
      (final-score (/ adjusted-score u100))
    )
    (if (> final-score max-stress-level)
      max-stress-level
      final-score
    )
  )
)

(define-private (get-stress-category (stress-score uint))
  (if (< stress-score u50)
    "low"
    (if (< stress-score u250)
      "medium"
      (if (< stress-score u500)
        "high"
        "critical"
      )
    )
  )
)

(define-private (increment-event-counter (user principal))
  (let
    (
      (current (default-to { count: u0 } (map-get? event-counter { user: user })))
      (new-count (+ (get count current) u1))
    )
    (map-set event-counter { user: user } { count: new-count })
    new-count
  )
)

(define-private (update-app-registry 
  (app-name (string-ascii 50))
  (notification-count uint)
  (stress-score uint))
  (let
    (
      (current-app (default-to
        { total-notifications: u0, total-stress: u0, user-count: u0, avg-stress: u0, is-active: true }
        (map-get? app-registry { app-name: app-name })
      ))
      (new-total-notifs (+ (get total-notifications current-app) notification-count))
      (new-total-stress (+ (get total-stress current-app) stress-score))
      (new-user-count (if (is-eq (get total-notifications current-app) u0)
        (+ (get user-count current-app) u1)
        (get user-count current-app)
      ))
      (new-avg-stress (if (> new-total-notifs u0)
        (/ new-total-stress new-total-notifs)
        u0
      ))
    )
    (map-set app-registry
      { app-name: app-name }
      {
        total-notifications: new-total-notifs,
        total-stress: new-total-stress,
        user-count: new-user-count,
        avg-stress: new-avg-stress,
        is-active: true
      }
    )
    true
  )
)

(define-private (update-user-app-statistics
  (user principal)
  (app-name (string-ascii 50))
  (notification-count uint)
  (stress-score uint)
  (timestamp uint))
  (let
    (
      (current-stats (default-to
        { notification-count: u0, stress-accumulated: u0, last-update: u0, peak-stress: u0 }
        (map-get? user-app-stats { user: user, app-name: app-name })
      ))
      (new-notif-count (+ (get notification-count current-stats) notification-count))
      (new-stress (+ (get stress-accumulated current-stats) stress-score))
      (new-peak (if (> stress-score (get peak-stress current-stats))
        stress-score
        (get peak-stress current-stats)
      ))
    )
    (map-set user-app-stats
      { user: user, app-name: app-name }
      {
        notification-count: new-notif-count,
        stress-accumulated: new-stress,
        last-update: timestamp,
        peak-stress: new-peak
      }
    )
    true
  )
)

;; Public functions

(define-public (log-notification-stress (app-name (string-ascii 50)) (notification-count uint))
  (let
    (
      (user tx-sender)
      (event-id (increment-event-counter user))
      (stress-score (calculate-stress-score notification-count))
      (stress-category (get-stress-category stress-score))
      (timestamp stacks-block-height)
    )
    (asserts! (not (var-get contract-paused)) err-contract-paused)
    (asserts! (> notification-count u0) err-invalid-input)
    (asserts! (> (len app-name) u0) err-invalid-input)
    
    ;; Record the event
    (map-set notification-events
      { user: user, event-id: event-id }
      {
        app-name: app-name,
        notification-count: notification-count,
        stress-score: stress-score,
        stress-category: stress-category,
        timestamp: timestamp
      }
    )
    
    ;; Update app registry
    (update-app-registry app-name notification-count stress-score)
    
    ;; Update user app statistics
    (update-user-app-statistics user app-name notification-count stress-score timestamp)
    
    ;; Update global variables
    (var-set total-notifications-tracked (+ (var-get total-notifications-tracked) notification-count))
    (var-set total-stress-accumulated (+ (var-get total-stress-accumulated) stress-score))
    
    (ok {
      event-id: event-id,
      stress-score: stress-score,
      stress-category: stress-category
    })
  )
)

(define-public (batch-log-notifications (entries (list 20 { app: (string-ascii 50), count: uint })))
  (begin
    (asserts! (not (var-get contract-paused)) err-contract-paused)
    (ok (map process-batch-entry entries))
  )
)

(define-private (process-batch-entry (entry { app: (string-ascii 50), count: uint }))
  (log-notification-stress (get app entry) (get count entry))
)

(define-public (set-stress-multiplier (new-multiplier uint))
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (asserts! (and (>= new-multiplier u50) (<= new-multiplier u200)) err-invalid-input)
    (var-set stress-multiplier-factor new-multiplier)
    (ok new-multiplier)
  )
)

(define-public (toggle-contract-pause)
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (var-set contract-paused (not (var-get contract-paused)))
    (ok (var-get contract-paused))
  )
)

;; Read-only functions

(define-read-only (get-notification-event (user principal) (event-id uint))
  (ok (map-get? notification-events { user: user, event-id: event-id }))
)

(define-read-only (get-app-stats (app-name (string-ascii 50)))
  (ok (map-get? app-registry { app-name: app-name }))
)

(define-read-only (get-user-app-stats (user principal) (app-name (string-ascii 50)))
  (ok (map-get? user-app-stats { user: user, app-name: app-name }))
)

(define-read-only (get-user-event-count (user principal))
  (ok (get count (default-to { count: u0 } (map-get? event-counter { user: user }))))
)

(define-read-only (get-global-metrics)
  (ok {
    total-notifications: (var-get total-notifications-tracked),
    total-stress: (var-get total-stress-accumulated),
    active-apps: (var-get active-app-count),
    paused: (var-get contract-paused),
    stress-multiplier: (var-get stress-multiplier-factor)
  })
)

(define-read-only (calculate-stress-preview (notification-count uint))
  (let
    (
      (stress-score (calculate-stress-score notification-count))
      (stress-category (get-stress-category stress-score))
    )
    (ok {
      stress-score: stress-score,
      stress-category: stress-category
    })
  )
)

(define-read-only (get-stress-thresholds)
  (ok {
    low: stress-low-threshold,
    medium: stress-medium-threshold,
    high: stress-high-threshold,
    max: max-stress-level,
    base-unit: stress-base-unit
  })
)

(define-read-only (is-contract-paused)
  (ok (var-get contract-paused))
)

(define-read-only (get-owner)
  (ok contract-owner)
)

;; title: red-dot-stress-multiplier
;; version:
;; summary:
;; description:

;; traits
;;

;; token definitions
;;

;; constants
;;

;; data vars
;;

;; data maps
;;

;; public functions
;;

;; read only functions
;;

;; private functions
;;

