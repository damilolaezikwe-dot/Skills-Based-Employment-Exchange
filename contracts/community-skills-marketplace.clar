;; Community Skills Marketplace Contract
;; Local talent exchange and apprenticeship matching system
;; Empowering communities through peer-to-peer skills development

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only u100)
(define-constant err-unauthorized u101)
(define-constant err-not-found u102)
(define-constant err-already-exists u103)
(define-constant err-invalid-input u104)
(define-constant err-insufficient-payment u105)
(define-constant err-skill-unavailable u106)
(define-constant err-session-conflict u107)
(define-constant err-rating-out-of-range u108)
(define-constant err-apprenticeship-full u109)
(define-constant err-not-authorized u110)

;; Data Variables
(define-data-var mentor-counter uint u0)
(define-data-var learner-counter uint u0)
(define-data-var skill-counter uint u0)
(define-data-var session-counter uint u0)
(define-data-var apprenticeship-counter uint u0)
(define-data-var total-mentors uint u0)
(define-data-var total-learners uint u0)
(define-data-var total-skills uint u0)
(define-data-var total-sessions uint u0)
(define-data-var total-apprenticeships uint u0)
(define-data-var platform-fee uint u1000) ;; in micro-STX
(define-data-var community-fund uint u0)

;; Data Maps
;; Mentor registration and profile management
(define-map mentors
  { mentor-id: uint }
  {
    user: principal,
    name: (string-ascii 100),
    contact: (string-ascii 100),
    location: (string-ascii 150),
    bio: (string-ascii 300),
    years-of-experience: uint,
    primary-skills: (string-ascii 200),
    secondary-skills: (string-ascii 200),
    teaching-languages: (string-ascii 100),
    availability-schedule: (string-ascii 200),
    hourly-rate: uint, ;; in micro-STX
    preferred-session-duration: uint, ;; minutes
    max-concurrent-students: uint,
    teaching-location: (string-ascii 100), ;; home, workshop, online, flexible
    equipment-available: (string-ascii 200),
    certification-documents: (string-ascii 200),
    total-students-taught: uint,
    completed-sessions: uint,
    average-rating: uint, ;; 1-5 scale * 100 for precision
    rating-count: uint,
    earnings-to-date: uint,
    specialization-focus: (string-ascii 100),
    mentor-level: (string-ascii 20), ;; apprentice, journeyman, master
    active: bool,
    registration-date: uint,
    last-activity: uint
  }
)

;; Learner registration and learning goals
(define-map learners
  { learner-id: uint }
  {
    user: principal,
    name: (string-ascii 100),
    contact: (string-ascii 100),
    location: (string-ascii 150),
    learning-goals: (string-ascii 300),
    current-skill-level: (string-ascii 50), ;; beginner, intermediate, advanced
    preferred-learning-style: (string-ascii 50), ;; hands-on, visual, theoretical
    available-schedule: (string-ascii 200),
    budget-per-session: uint, ;; in micro-STX
    preferred-session-duration: uint, ;; minutes
    learning-languages: (string-ascii 100),
    transportation-available: bool,
    learning-location-preference: (string-ascii 100), ;; home, mentor-location, community-center
    previous-experience: (string-ascii 200),
    learning-objectives: (string-ascii 300),
    skills-completed: (list 10 uint), ;; list of skill IDs
    sessions-attended: uint,
    total-hours-learned: uint,
    certifications-earned: uint,
    average-mentor-rating: uint, ;; how learner rates mentors
    mentor-rating-count: uint,
    amount-spent: uint,
    preferred-mentors: (list 5 uint), ;; mentor IDs
    active: bool,
    registration-date: uint,
    last-activity: uint
  }
)

;; Skills catalog and taxonomy
(define-map skills
  { skill-id: uint }
  {
    skill-name: (string-ascii 100),
    category: (string-ascii 50), ;; trade, technology, business, arts, agriculture
    subcategory: (string-ascii 50),
    skill-description: (string-ascii 300),
    difficulty-level: uint, ;; 1-5 scale
    typical-learning-duration: uint, ;; hours
    prerequisites: (string-ascii 200),
    tools-required: (string-ascii 200),
    materials-needed: (string-ascii 200),
    safety-requirements: (string-ascii 200),
    certification-available: bool,
    market-demand: uint, ;; 1-5 scale
    average-earning-potential: uint, ;; estimated monthly income in micro-STX
    related-skills: (list 5 uint), ;; skill IDs
    available-mentors: uint, ;; count of mentors teaching this skill
    completed-apprenticeships: uint,
    skill-tags: (string-ascii 150),
    created-by: principal,
    creation-date: uint,
    last-updated: uint,
    active: bool
  }
)

;; Learning session coordination and tracking
(define-map learning-sessions
  { session-id: uint }
  {
    mentor-id: uint,
    learner-id: uint,
    skill-id: uint,
    session-type: (string-ascii 30), ;; individual, group, workshop, assessment
    session-title: (string-ascii 100),
    session-description: (string-ascii 200),
    scheduled-date: uint,
    scheduled-time: (string-ascii 10), ;; HH:MM format
    duration-minutes: uint,
    session-location: (string-ascii 150),
    session-fee: uint, ;; in micro-STX
    materials-required: (string-ascii 150),
    learning-objectives: (string-ascii 200),
    prerequisites-check: bool,
    max-participants: uint,
    current-participants: uint,
    session-status: (string-ascii 20), ;; scheduled, in-progress, completed, cancelled
    attendance-confirmed: bool,
    session-notes: (string-ascii 400),
    skills-demonstrated: (string-ascii 200),
    homework-assigned: (string-ascii 200),
    mentor-rating: uint, ;; learner rates mentor
    learner-engagement: uint, ;; mentor rates learner engagement
    learning-progress: uint, ;; 1-100 percentage
    follow-up-needed: bool,
    certification-progress: uint, ;; percentage toward certification
    created-date: uint,
    completed-date: uint
  }
)

;; Long-term apprenticeship programs
(define-map apprenticeships
  { apprenticeship-id: uint }
  {
    mentor-id: uint,
    apprentice-id: uint,
    skill-id: uint,
    apprenticeship-title: (string-ascii 100),
    program-description: (string-ascii 300),
    duration-weeks: uint,
    weekly-hours: uint,
    start-date: uint,
    end-date: uint,
    apprenticeship-fee: uint, ;; total program fee in micro-STX
    payment-schedule: (string-ascii 50), ;; weekly, monthly, upfront, completion
    learning-milestones: (string-ascii 400),
    practical-projects: (string-ascii 300),
    assessment-criteria: (string-ascii 300),
    certification-outcome: (string-ascii 100),
    mentor-commitment: (string-ascii 200),
    apprentice-commitment: (string-ascii 200),
    program-status: (string-ascii 20), ;; active, completed, paused, terminated
    completion-percentage: uint,
    milestone-achievements: uint,
    practical-hours-completed: uint,
    theoretical-hours-completed: uint,
    final-assessment-score: uint,
    mentor-satisfaction: uint,
    apprentice-satisfaction: uint,
    employment-outcome: bool, ;; did apprentice find employment
    certification-earned: bool,
    created-date: uint,
    completion-date: uint
  }
)

;; Community skill validation and certification
(define-map skill-certifications
  { certification-id: uint }
  {
    learner-id: uint,
    skill-id: uint,
    mentor-id: uint, ;; certifying mentor
    certification-type: (string-ascii 50), ;; basic, intermediate, advanced, master
    certification-name: (string-ascii 100),
    assessment-method: (string-ascii 100), ;; practical-test, portfolio, peer-review
    assessment-score: uint, ;; percentage
    practical-demonstration: bool,
    peer-validation: bool,
    community-recognition: bool,
    certification-date: uint,
    expiry-date: uint,
    renewal-required: bool,
    continuing-education-hours: uint,
    certification-level: uint, ;; 1-5 scale
    industry-recognition: bool,
    transferable-skills: (string-ascii 200),
    career-pathways: (string-ascii 200),
    certification-document: (string-ascii 200),
    blockchain-verified: bool,
    active: bool
  }
)

;; Public Functions

;; Register as a mentor/skills provider
(define-public (register-mentor (name (string-ascii 100))
                               (contact (string-ascii 100))
                               (location (string-ascii 150))
                               (primary-skills (string-ascii 200))
                               (years-experience uint)
                               (hourly-rate uint)
                               (max-students uint))
  (let (
    (new-mentor-id (+ (var-get mentor-counter) u1))
    (current-block stacks-block-height)
  )
    ;; Validate inputs
    (asserts! (> (len name) u0) (err err-invalid-input))
    (asserts! (> (len primary-skills) u10) (err err-invalid-input))
    (asserts! (> years-experience u0) (err err-invalid-input))
    (asserts! (> max-students u0) (err err-invalid-input))
    ;; Register mentor
    (map-set mentors { mentor-id: new-mentor-id }
      {
        user: tx-sender,
        name: name,
        contact: contact,
        location: location,
        bio: "",
        years-of-experience: years-experience,
        primary-skills: primary-skills,
        secondary-skills: "",
        teaching-languages: "English",
        availability-schedule: "Flexible",
        hourly-rate: hourly-rate,
        preferred-session-duration: u60, ;; default 1 hour
        max-concurrent-students: max-students,
        teaching-location: "Flexible",
        equipment-available: "",
        certification-documents: "",
        total-students-taught: u0,
        completed-sessions: u0,
        average-rating: u500, ;; 5.0 * 100
        rating-count: u0,
        earnings-to-date: u0,
        specialization-focus: "",
        mentor-level: "journeyman",
        active: true,
        registration-date: current-block,
        last-activity: current-block
      }
    )
    ;; Update counters
    (var-set mentor-counter new-mentor-id)
    (var-set total-mentors (+ (var-get total-mentors) u1))
    (ok new-mentor-id)
  )
)

;; Register as a learner/skills seeker
(define-public (register-learner (name (string-ascii 100))
                                (contact (string-ascii 100))
                                (location (string-ascii 150))
                                (learning-goals (string-ascii 300))
                                (skill-level (string-ascii 50))
                                (budget-per-session uint))
  (let (
    (new-learner-id (+ (var-get learner-counter) u1))
    (current-block stacks-block-height)
  )
    ;; Validate inputs
    (asserts! (> (len name) u0) (err err-invalid-input))
    (asserts! (> (len learning-goals) u10) (err err-invalid-input))
    (asserts! (> budget-per-session u0) (err err-invalid-input))
    ;; Register learner
    (map-set learners { learner-id: new-learner-id }
      {
        user: tx-sender,
        name: name,
        contact: contact,
        location: location,
        learning-goals: learning-goals,
        current-skill-level: skill-level,
        preferred-learning-style: "hands-on",
        available-schedule: "Flexible",
        budget-per-session: budget-per-session,
        preferred-session-duration: u60, ;; default 1 hour
        learning-languages: "English",
        transportation-available: true,
        learning-location-preference: "Flexible",
        previous-experience: "",
        learning-objectives: "",
        skills-completed: (list),
        sessions-attended: u0,
        total-hours-learned: u0,
        certifications-earned: u0,
        average-mentor-rating: u500, ;; 5.0 * 100
        mentor-rating-count: u0,
        amount-spent: u0,
        preferred-mentors: (list),
        active: true,
        registration-date: current-block,
        last-activity: current-block
      }
    )
    ;; Update counters
    (var-set learner-counter new-learner-id)
    (var-set total-learners (+ (var-get total-learners) u1))
    (ok new-learner-id)
  )
)

;; Register a new skill in the marketplace
(define-public (register-skill (skill-name (string-ascii 100))
                              (category (string-ascii 50))
                              (description (string-ascii 300))
                              (difficulty-level uint)
                              (typical-duration uint))
  (let (
    (new-skill-id (+ (var-get skill-counter) u1))
    (current-block stacks-block-height)
  )
    ;; Validate inputs
    (asserts! (> (len skill-name) u0) (err err-invalid-input))
    (asserts! (> (len description) u10) (err err-invalid-input))
    (asserts! (>= difficulty-level u1) (err err-invalid-input))
    (asserts! (<= difficulty-level u5) (err err-invalid-input))
    (asserts! (> typical-duration u0) (err err-invalid-input))
    ;; Register skill
    (map-set skills { skill-id: new-skill-id }
      {
        skill-name: skill-name,
        category: category,
        subcategory: "",
        skill-description: description,
        difficulty-level: difficulty-level,
        typical-learning-duration: typical-duration,
        prerequisites: "",
        tools-required: "",
        materials-needed: "",
        safety-requirements: "",
        certification-available: false,
        market-demand: u3, ;; default moderate demand
        average-earning-potential: u0,
        related-skills: (list),
        available-mentors: u0,
        completed-apprenticeships: u0,
        skill-tags: "",
        created-by: tx-sender,
        creation-date: current-block,
        last-updated: current-block,
        active: true
      }
    )
    ;; Update counters
    (var-set skill-counter new-skill-id)
    (var-set total-skills (+ (var-get total-skills) u1))
    (ok new-skill-id)
  )
)

;; Schedule a learning session
(define-public (schedule-session (mentor-id uint)
                                (learner-id uint)
                                (skill-id uint)
                                (session-title (string-ascii 100))
                                (scheduled-date uint)
                                (duration-minutes uint)
                                (session-fee uint))
  (let (
    (mentor (unwrap! (map-get? mentors { mentor-id: mentor-id }) (err err-not-found)))
    (learner (unwrap! (map-get? learners { learner-id: learner-id }) (err err-not-found)))
    (skill (unwrap! (map-get? skills { skill-id: skill-id }) (err err-not-found)))
    (new-session-id (+ (var-get session-counter) u1))
    (current-block stacks-block-height)
  )
    ;; Validate authorization
    (asserts! (or (is-eq tx-sender (get user mentor)) (is-eq tx-sender (get user learner))) (err err-not-authorized))
    ;; Validate inputs
    (asserts! (get active mentor) (err err-skill-unavailable))
    (asserts! (get active learner) (err err-skill-unavailable))
    (asserts! (get active skill) (err err-skill-unavailable))
    (asserts! (> scheduled-date current-block) (err err-invalid-input))
    (asserts! (> duration-minutes u0) (err err-invalid-input))
    (asserts! (>= session-fee (var-get platform-fee)) (err err-insufficient-payment))
    ;; Create session
    (map-set learning-sessions { session-id: new-session-id }
      {
        mentor-id: mentor-id,
        learner-id: learner-id,
        skill-id: skill-id,
        session-type: "individual",
        session-title: session-title,
        session-description: "Learning session",
        scheduled-date: scheduled-date,
        scheduled-time: "09:00",
        duration-minutes: duration-minutes,
        session-location: (get teaching-location mentor),
        session-fee: session-fee,
        materials-required: (get materials-needed skill),
        learning-objectives: "Complete session objectives",
        prerequisites-check: false,
        max-participants: u1,
        current-participants: u1,
        session-status: "scheduled",
        attendance-confirmed: false,
        session-notes: "Session completed successfully",
        skills-demonstrated: "Skills practiced and demonstrated",
        homework-assigned: "Practice exercises assigned",
        mentor-rating: u0,
        learner-engagement: u0,
        learning-progress: u0,
        follow-up-needed: false,
        certification-progress: u0,
        created-date: current-block,
        completed-date: u0
      }
    )
    ;; Update counters
    (var-set session-counter new-session-id)
    (var-set total-sessions (+ (var-get total-sessions) u1))
    (ok new-session-id)
  )
)

;; Complete a learning session with ratings
(define-public (complete-session (session-id uint)
                                (mentor-rating uint)
                                (learner-engagement uint)
                                (learning-progress uint)
                                (session-notes (string-ascii 400)))
  (let (
    (session (unwrap! (map-get? learning-sessions { session-id: session-id }) (err err-not-found)))
    (mentor (unwrap! (map-get? mentors { mentor-id: (get mentor-id session) }) (err err-not-found)))
    (learner (unwrap! (map-get? learners { learner-id: (get learner-id session) }) (err err-not-found)))
    (current-block stacks-block-height)
  )
    ;; Validate authorization (mentor or learner can complete)
    (asserts! (or (is-eq tx-sender (get user mentor)) (is-eq tx-sender (get user learner))) (err err-not-authorized))
    ;; Validate session status
    (asserts! (is-eq (get session-status session) "scheduled") (err err-invalid-input))
    ;; Validate ratings
    (asserts! (>= mentor-rating u1) (err err-rating-out-of-range))
    (asserts! (<= mentor-rating u5) (err err-rating-out-of-range))
    (asserts! (>= learner-engagement u1) (err err-rating-out-of-range))
    (asserts! (<= learner-engagement u5) (err err-rating-out-of-range))
    (asserts! (<= learning-progress u100) (err err-invalid-input))
    ;; Update session record
    (map-set learning-sessions { session-id: session-id }
      (merge session {
        session-status: "completed",
        mentor-rating: mentor-rating,
        learner-engagement: learner-engagement,
        learning-progress: learning-progress,
        session-notes: session-notes,
        attendance-confirmed: true,
        completed-date: current-block
      })
    )
    ;; Update mentor statistics
    (map-set mentors { mentor-id: (get mentor-id session) }
      (merge mentor {
        completed-sessions: (+ (get completed-sessions mentor) u1),
        average-rating: (calculate-new-average (get average-rating mentor) (get rating-count mentor) (* mentor-rating u100)),
        rating-count: (+ (get rating-count mentor) u1),
        earnings-to-date: (+ (get earnings-to-date mentor) (get session-fee session)),
        last-activity: current-block
      })
    )
    ;; Update learner statistics
    (map-set learners { learner-id: (get learner-id session) }
      (merge learner {
        sessions-attended: (+ (get sessions-attended learner) u1),
        total-hours-learned: (+ (get total-hours-learned learner) (/ (get duration-minutes session) u60)),
        amount-spent: (+ (get amount-spent learner) (get session-fee session)),
        last-activity: current-block
      })
    )
    ;; Add platform fee to community fund
    (var-set community-fund (+ (var-get community-fund) (var-get platform-fee)))
    (ok true)
  )
)

;; Start an apprenticeship program
(define-public (create-apprenticeship (mentor-id uint)
                                     (apprentice-id uint)
                                     (skill-id uint)
                                     (program-title (string-ascii 100))
                                     (duration-weeks uint)
                                     (weekly-hours uint)
                                     (total-fee uint))
  (let (
    (mentor (unwrap! (map-get? mentors { mentor-id: mentor-id }) (err err-not-found)))
    (apprentice (unwrap! (map-get? learners { learner-id: apprentice-id }) (err err-not-found)))
    (skill (unwrap! (map-get? skills { skill-id: skill-id }) (err err-not-found)))
    (new-apprenticeship-id (+ (var-get apprenticeship-counter) u1))
    (current-block stacks-block-height)
  )
    ;; Validate authorization
    (asserts! (is-eq tx-sender (get user mentor)) (err err-not-authorized))
    ;; Validate inputs
    (asserts! (get active mentor) (err err-skill-unavailable))
    (asserts! (get active apprentice) (err err-skill-unavailable))
    (asserts! (get active skill) (err err-skill-unavailable))
    (asserts! (> duration-weeks u0) (err err-invalid-input))
    (asserts! (> weekly-hours u0) (err err-invalid-input))
    (asserts! (> total-fee u0) (err err-invalid-input))
    ;; Create apprenticeship
    (map-set apprenticeships { apprenticeship-id: new-apprenticeship-id }
      {
        mentor-id: mentor-id,
        apprentice-id: apprentice-id,
        skill-id: skill-id,
        apprenticeship-title: program-title,
        program-description: "",
        duration-weeks: duration-weeks,
        weekly-hours: weekly-hours,
        start-date: current-block,
        end-date: (+ current-block (* duration-weeks u1008)), ;; approximate blocks per week
        apprenticeship-fee: total-fee,
        payment-schedule: "monthly",
        learning-milestones: "",
        practical-projects: "",
        assessment-criteria: "",
        certification-outcome: "",
        mentor-commitment: "",
        apprentice-commitment: "",
        program-status: "active",
        completion-percentage: u0,
        milestone-achievements: u0,
        practical-hours-completed: u0,
        theoretical-hours-completed: u0,
        final-assessment-score: u0,
        mentor-satisfaction: u0,
        apprentice-satisfaction: u0,
        employment-outcome: false,
        certification-earned: false,
        created-date: current-block,
        completion-date: u0
      }
    )
    ;; Update counters
    (var-set apprenticeship-counter new-apprenticeship-id)
    (var-set total-apprenticeships (+ (var-get total-apprenticeships) u1))
    (ok new-apprenticeship-id)
  )
)

;; Rate a mentor after a session
(define-public (rate-mentor (session-id uint) (rating uint))
  (let (
    (session (unwrap! (map-get? learning-sessions { session-id: session-id }) (err err-not-found)))
    (learner (unwrap! (map-get? learners { learner-id: (get learner-id session) }) (err err-not-found)))
  )
    ;; Validate authorization (only the learner can rate)
    (asserts! (is-eq tx-sender (get user learner)) (err err-not-authorized))
    ;; Validate rating
    (asserts! (>= rating u1) (err err-rating-out-of-range))
    (asserts! (<= rating u5) (err err-rating-out-of-range))
    ;; Validate session is completed
    (asserts! (is-eq (get session-status session) "completed") (err err-invalid-input))
    ;; Update session with rating
    (map-set learning-sessions { session-id: session-id }
      (merge session {
        mentor-rating: rating
      })
    )
    (ok true)
  )
)

;; Read-only Functions

;; Get mentor information
(define-read-only (get-mentor (mentor-id uint))
  (map-get? mentors { mentor-id: mentor-id })
)

;; Get learner information
(define-read-only (get-learner (learner-id uint))
  (map-get? learners { learner-id: learner-id })
)

;; Get skill information
(define-read-only (get-skill (skill-id uint))
  (map-get? skills { skill-id: skill-id })
)

;; Get session information
(define-read-only (get-session (session-id uint))
  (map-get? learning-sessions { session-id: session-id })
)

;; Get apprenticeship information
(define-read-only (get-apprenticeship (apprenticeship-id uint))
  (map-get? apprenticeships { apprenticeship-id: apprenticeship-id })
)

;; Get platform statistics
(define-read-only (get-platform-stats)
  {
    total-mentors: (var-get total-mentors),
    total-learners: (var-get total-learners),
    total-skills: (var-get total-skills),
    total-sessions: (var-get total-sessions),
    total-apprenticeships: (var-get total-apprenticeships),
    community-fund: (var-get community-fund),
    platform-fee: (var-get platform-fee)
  }
)

;; Private Functions

;; Calculate new average rating
(define-private (calculate-new-average (current-average uint) (count uint) (new-rating uint))
  (let (
    (total-points (+ (* current-average count) new-rating))
    (new-count (+ count u1))
  )
    (if (> new-count u0)
      (/ total-points new-count)
      new-rating
    )
  )
)

;; Check if mentor is available for new students
(define-private (is-mentor-available (mentor-id uint))
  (match (map-get? mentors { mentor-id: mentor-id })
    mentor (and
      (get active mentor)
      (< (get total-students-taught mentor) (get max-concurrent-students mentor))
    )
    false
  )
)

;; Calculate session compatibility score
(define-private (calculate-compatibility (mentor-id uint) (learner-id uint))
  ;; Simplified compatibility calculation
  ;; In a real implementation, this would consider location, schedule, budget, etc.
  u75 ;; default 75% compatibility
)
