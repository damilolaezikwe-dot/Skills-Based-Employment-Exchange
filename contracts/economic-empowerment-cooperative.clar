;; Economic Empowerment Cooperative Contract
;; Micro-lending and business incubation for community entrepreneurs
;; Creating pathways to economic independence through collaborative finance

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only u200)
(define-constant err-unauthorized u201)
(define-constant err-not-found u202)
(define-constant err-already-exists u203)
(define-constant err-invalid-input u204)
(define-constant err-insufficient-funds u205)
(define-constant err-loan-not-active u206)
(define-constant err-payment-overdue u207)
(define-constant err-credit-score-low u208)
(define-constant err-business-inactive u209)
(define-constant err-investment-closed u210)
(define-constant err-withdrawal-limit u211)

;; Data Variables
(define-data-var member-counter uint u0)
(define-data-var loan-counter uint u0)
(define-data-var business-counter uint u0)
(define-data-var investment-counter uint u0)
(define-data-var total-members uint u0)
(define-data-var total-loans uint u0)
(define-data-var total-businesses uint u0)
(define-data-var total-investments uint u0)
(define-data-var cooperative-fund uint u0)
(define-data-var loan-fund uint u0)
(define-data-var investment-fund uint u0)
(define-data-var default-interest-rate uint u500) ;; 5% * 100 for precision
(define-data-var membership-fee uint u5000) ;; in micro-STX
(define-data-var loan-processing-fee uint u2500) ;; 2.5% of loan amount

;; Data Maps
;; Community member registration and credit profiles
(define-map members
  { member-id: uint }
  {
    user: principal,
    name: (string-ascii 100),
    contact: (string-ascii 100),
    address: (string-ascii 200),
    occupation: (string-ascii 100),
    monthly-income: uint, ;; in micro-STX
    employment-status: (string-ascii 50), ;; employed, self-employed, unemployed, student
    business-experience: uint, ;; years
    financial-goals: (string-ascii 300),
    savings-capacity: uint, ;; monthly amount in micro-STX
    risk-tolerance: (string-ascii 20), ;; low, medium, high
    preferred-investment-sectors: (string-ascii 200),
    credit-score: uint, ;; 300-850 scale
    payment-history: uint, ;; percentage of on-time payments
    total-borrowed: uint,
    total-repaid: uint,
    active-loans: uint,
    successful-businesses: uint,
    investments-made: uint,
    total-invested: uint,
    total-returns: uint,
    community-contributions: uint,
    member-level: (string-ascii 20), ;; basic, silver, gold, platinum
    membership-date: uint,
    last-activity: uint,
    active: bool
  }
)

;; Micro-lending system with flexible terms
(define-map loans
  { loan-id: uint }
  {
    borrower-id: uint,
    loan-amount: uint, ;; in micro-STX
    loan-purpose: (string-ascii 200),
    business-plan: (string-ascii 500),
    interest-rate: uint, ;; percentage * 100
    loan-term-months: uint,
    repayment-frequency: (string-ascii 20), ;; weekly, bi-weekly, monthly
    collateral-type: (string-ascii 100),
    collateral-value: uint,
    guarantors: (list 3 uint), ;; member IDs
    approval-required: bool,
    approved-by: (optional uint), ;; member ID of approver
    approval-date: uint,
    loan-status: (string-ascii 20), ;; pending, approved, active, completed, defaulted
    disbursement-date: uint,
    first-payment-due: uint,
    next-payment-due: uint,
    monthly-payment: uint,
    total-payments-due: uint,
    payments-made: uint,
    amount-repaid: uint,
    remaining-balance: uint,
    late-payments: uint,
    grace-period-days: uint,
    penalty-rate: uint, ;; additional interest for late payments
    loan-notes: (string-ascii 400),
    created-date: uint,
    completion-date: uint
  }
)

;; Business registration and incubation tracking
(define-map businesses
  { business-id: uint }
  {
    owner-id: uint,
    business-name: (string-ascii 150),
    business-type: (string-ascii 100),
    industry-sector: (string-ascii 100), ;; agriculture, retail, services, manufacturing
    business-description: (string-ascii 400),
    business-stage: (string-ascii 50), ;; idea, startup, growth, established
    start-date: uint,
    initial-investment: uint,
    funding-sources: (string-ascii 200),
    revenue-model: (string-ascii 300),
    target-market: (string-ascii 200),
    competitive-advantages: (string-ascii 300),
    growth-projections: (string-ascii 300),
    employment-created: uint, ;; number of jobs
    monthly-revenue: uint,
    monthly-expenses: uint,
    profit-margin: uint, ;; percentage
    business-assets: uint,
    business-liabilities: uint,
    market-reach: (string-ascii 100), ;; local, regional, national
    sustainability-practices: (string-ascii 200),
    technology-adoption: bool,
    mentorship-received: uint, ;; hours
    training-completed: uint, ;; hours
    certifications-earned: (string-ascii 200),
    partnership-collaborations: uint,
    community-impact-score: uint, ;; 1-100 scale
    business-status: (string-ascii 20), ;; active, paused, closed, sold
    success-metrics: (string-ascii 300),
    challenges-faced: (string-ascii 300),
    last-updated: uint
  }
)

;; Community investment opportunities
(define-map investments
  { investment-id: uint }
  {
    business-id: uint,
    investment-type: (string-ascii 50), ;; equity, revenue-share, loan-conversion
    investment-title: (string-ascii 100),
    investment-description: (string-ascii 400),
    funding-target: uint, ;; total amount needed
    minimum-investment: uint,
    maximum-investment: uint,
    expected-return-rate: uint, ;; annual percentage
    investment-term-months: uint,
    risk-level: (string-ascii 20), ;; low, medium, high
    use-of-funds: (string-ascii 300),
    projected-outcomes: (string-ascii 300),
    investor-benefits: (string-ascii 300),
    voting-rights: bool,
    profit-sharing-percentage: uint,
    reporting-frequency: (string-ascii 20), ;; monthly, quarterly, annual
    exit-strategy: (string-ascii 200),
    investment-status: (string-ascii 20), ;; open, funded, active, completed, closed
    funding-deadline: uint,
    current-funding: uint,
    investor-count: uint,
    average-investment: uint,
    returns-distributed: uint,
    performance-rating: uint, ;; 1-5 scale
    community-support-score: uint, ;; community voting score
    created-date: uint,
    funding-completion-date: uint,
    maturity-date: uint
  }
)

;; Individual investment tracking
(define-map member-investments
  { investment-record-id: uint }
  {
    member-id: uint,
    investment-id: uint,
    investment-amount: uint,
    investment-date: uint,
    shares-owned: uint,
    voting-weight: uint,
    expected-returns: uint,
    returns-received: uint,
    return-payments: uint, ;; number of payments received
    last-return-date: uint,
    investment-status: (string-ascii 20), ;; active, matured, exited
    satisfaction-rating: uint, ;; investor's satisfaction
    reinvestment-preference: bool
  }
)

;; Financial education and training programs
(define-map financial-education
  { program-id: uint }
  {
    program-name: (string-ascii 100),
    program-type: (string-ascii 50), ;; workshop, course, mentorship, webinar
    program-description: (string-ascii 400),
    target-audience: (string-ascii 100), ;; entrepreneurs, savers, borrowers, investors
    learning-objectives: (string-ascii 300),
    curriculum-topics: (string-ascii 400),
    instructor-qualifications: (string-ascii 200),
    program-duration: uint, ;; hours
    session-count: uint,
    max-participants: uint,
    enrollment-fee: uint,
    materials-provided: (string-ascii 200),
    certification-offered: bool,
    practical-exercises: bool,
    peer-learning-component: bool,
    follow-up-support: (string-ascii 200),
    success-rate: uint, ;; percentage of participants who meet objectives
    participant-feedback: uint, ;; average satisfaction score
    program-status: (string-ascii 20), ;; planned, active, completed, cancelled
    next-session-date: uint,
    enrollment-deadline: uint,
    created-date: uint
  }
)

;; Mentorship and business advisory services
(define-map mentorship-programs
  { mentorship-id: uint }
  {
    mentor-id: uint,
    mentee-id: uint,
    business-id: uint,
    mentorship-type: (string-ascii 50), ;; business-planning, financial-management, marketing
    mentorship-goals: (string-ascii 300),
    meeting-schedule: (string-ascii 100),
    mentorship-duration: uint, ;; weeks
    sessions-planned: uint,
    sessions-completed: uint,
    progress-milestones: (string-ascii 400),
    resources-provided: (string-ascii 300),
    practical-assignments: (string-ascii 300),
    network-introductions: uint,
    skills-developed: (string-ascii 300),
    business-improvements: (string-ascii 300),
    revenue-impact: uint, ;; percentage increase
    mentor-satisfaction: uint,
    mentee-satisfaction: uint,
    continuation-recommended: bool,
    success-outcomes: (string-ascii 300),
    mentorship-status: (string-ascii 20), ;; active, completed, paused, terminated
    start-date: uint,
    completion-date: uint
  }
)

;; Public Functions

;; Register as cooperative member
(define-public (register-member (name (string-ascii 100))
                               (contact (string-ascii 100))
                               (address (string-ascii 200))
                               (occupation (string-ascii 100))
                               (monthly-income uint)
                               (business-experience uint))
  (let (
    (new-member-id (+ (var-get member-counter) u1))
    (current-block stacks-block-height)
    (membership-fee-amount (var-get membership-fee))
  )
    ;; Validate inputs
    (asserts! (> (len name) u0) (err err-invalid-input))
    (asserts! (> (len occupation) u0) (err err-invalid-input))
    (asserts! (> monthly-income u0) (err err-invalid-input))
    ;; Pay membership fee
    ;; In a real implementation, this would involve STX transfer
    ;; Register member
    (map-set members { member-id: new-member-id }
      {
        user: tx-sender,
        name: name,
        contact: contact,
        address: address,
        occupation: occupation,
        monthly-income: monthly-income,
        employment-status: "employed",
        business-experience: business-experience,
        financial-goals: "",
        savings-capacity: (/ monthly-income u10), ;; default 10% of income
        risk-tolerance: "medium",
        preferred-investment-sectors: "",
        credit-score: u650, ;; default fair credit score
        payment-history: u100, ;; start with perfect history
        total-borrowed: u0,
        total-repaid: u0,
        active-loans: u0,
        successful-businesses: u0,
        investments-made: u0,
        total-invested: u0,
        total-returns: u0,
        community-contributions: membership-fee-amount,
        member-level: "basic",
        membership-date: current-block,
        last-activity: current-block,
        active: true
      }
    )
    ;; Update counters and funds
    (var-set member-counter new-member-id)
    (var-set total-members (+ (var-get total-members) u1))
    (var-set cooperative-fund (+ (var-get cooperative-fund) membership-fee-amount))
    (ok new-member-id)
  )
)

;; Apply for a micro-loan
(define-public (apply-for-loan (loan-amount uint)
                              (loan-purpose (string-ascii 200))
                              (business-plan (string-ascii 500))
                              (loan-term-months uint)
                              (collateral-value uint))
  (let (
    (borrower (get-member-by-principal tx-sender))
    (new-loan-id (+ (var-get loan-counter) u1))
    (current-block stacks-block-height)
    (processing-fee (* loan-amount (var-get loan-processing-fee) (/ u1 u10000)))
  )
    ;; Validate borrower exists
    (asserts! (is-some borrower) (err err-not-found))
    (let ((borrower-data (unwrap! borrower (err err-not-found))))
      ;; Validate inputs
      (asserts! (> loan-amount u0) (err err-invalid-input))
      (asserts! (> (len loan-purpose) u10) (err err-invalid-input))
      (asserts! (> loan-term-months u0) (err err-invalid-input))
      (asserts! (<= loan-term-months u60) (err err-invalid-input)) ;; max 5 years
      ;; Check credit eligibility
      (asserts! (>= (get credit-score borrower-data) u500) (err err-credit-score-low))
      ;; Create loan application
      (map-set loans { loan-id: new-loan-id }
        {
          borrower-id: (get member-id borrower-data),
          loan-amount: loan-amount,
          loan-purpose: loan-purpose,
          business-plan: business-plan,
          interest-rate: (var-get default-interest-rate),
          loan-term-months: loan-term-months,
          repayment-frequency: "monthly",
          collateral-type: "mixed",
          collateral-value: collateral-value,
          guarantors: (list),
          approval-required: (> loan-amount u100000), ;; loans over $100 need approval
          approved-by: none,
          approval-date: u0,
          loan-status: "pending",
          disbursement-date: u0,
          first-payment-due: u0,
          next-payment-due: u0,
          monthly-payment: (/ loan-amount loan-term-months), ;; Simplified payment calculation
          total-payments-due: u0,
          payments-made: u0,
          amount-repaid: u0,
          remaining-balance: loan-amount,
          late-payments: u0,
          grace-period-days: u7,
          penalty-rate: u200, ;; 2% penalty
          loan-notes: "",
          created-date: current-block,
          completion-date: u0
        }
      )
      ;; Update counters
      (var-set loan-counter new-loan-id)
      (var-set total-loans (+ (var-get total-loans) u1))
      ;; Add processing fee to cooperative fund
      (var-set cooperative-fund (+ (var-get cooperative-fund) processing-fee))
      (ok new-loan-id)
    )
  )
)

;; Register a new business
(define-public (register-business (business-name (string-ascii 150))
                                 (business-type (string-ascii 100))
                                 (industry-sector (string-ascii 100))
                                 (business-description (string-ascii 400))
                                 (initial-investment uint))
  (let (
    (owner (get-member-by-principal tx-sender))
    (new-business-id (+ (var-get business-counter) u1))
    (current-block stacks-block-height)
  )
    ;; Validate owner exists
    (asserts! (is-some owner) (err err-not-found))
    (let ((owner-data (unwrap! owner (err err-not-found))))
      ;; Validate inputs
      (asserts! (> (len business-name) u0) (err err-invalid-input))
      (asserts! (> (len business-description) u20) (err err-invalid-input))
      (asserts! (> initial-investment u0) (err err-invalid-input))
      ;; Create business record
      (map-set businesses { business-id: new-business-id }
        {
          owner-id: (get member-id owner-data),
          business-name: business-name,
          business-type: business-type,
          industry-sector: industry-sector,
          business-description: business-description,
          business-stage: "startup",
          start-date: current-block,
          initial-investment: initial-investment,
          funding-sources: "personal",
          revenue-model: "",
          target-market: "",
          competitive-advantages: "",
          growth-projections: "",
          employment-created: u1, ;; owner is employed
          monthly-revenue: u0,
          monthly-expenses: u0,
          profit-margin: u0,
          business-assets: initial-investment,
          business-liabilities: u0,
          market-reach: "local",
          sustainability-practices: "",
          technology-adoption: false,
          mentorship-received: u0,
          training-completed: u0,
          certifications-earned: "",
          partnership-collaborations: u0,
          community-impact-score: u50, ;; default score
          business-status: "active",
          success-metrics: "",
          challenges-faced: "",
          last-updated: current-block
        }
      )
      ;; Update member business count
      (update-member-business-success (get member-id owner-data))
      ;; Update counters
      (var-set business-counter new-business-id)
      (var-set total-businesses (+ (var-get total-businesses) u1))
      (ok new-business-id)
    )
  )
)

;; Create investment opportunity
(define-public (create-investment-opportunity (business-id uint)
                                            (investment-title (string-ascii 100))
                                            (funding-target uint)
                                            (expected-return-rate uint)
                                            (investment-term-months uint))
  (let (
    (business (unwrap! (map-get? businesses { business-id: business-id }) (err err-not-found)))
    (owner (unwrap! (map-get? members { member-id: (get owner-id business) }) (err err-not-found)))
    (new-investment-id (+ (var-get investment-counter) u1))
    (current-block stacks-block-height)
  )
    ;; Validate authorization
    (asserts! (is-eq tx-sender (get user owner)) (err err-unauthorized))
    ;; Validate business is active
    (asserts! (is-eq (get business-status business) "active") (err err-business-inactive))
    ;; Validate inputs
    (asserts! (> funding-target u0) (err err-invalid-input))
    (asserts! (> expected-return-rate u0) (err err-invalid-input))
    (asserts! (> investment-term-months u0) (err err-invalid-input))
    ;; Create investment opportunity
    (map-set investments { investment-id: new-investment-id }
      {
        business-id: business-id,
        investment-type: "revenue-share",
        investment-title: investment-title,
        investment-description: "",
        funding-target: funding-target,
        minimum-investment: (/ funding-target u100), ;; 1% of target minimum
        maximum-investment: (/ funding-target u4), ;; 25% of target maximum
        expected-return-rate: expected-return-rate,
        investment-term-months: investment-term-months,
        risk-level: "medium",
        use-of-funds: "",
        projected-outcomes: "",
        investor-benefits: "",
        voting-rights: false,
        profit-sharing-percentage: expected-return-rate,
        reporting-frequency: "quarterly",
        exit-strategy: "",
        investment-status: "open",
        funding-deadline: (+ current-block u4320), ;; 30 days from creation
        current-funding: u0,
        investor-count: u0,
        average-investment: u0,
        returns-distributed: u0,
        performance-rating: u0,
        community-support-score: u0,
        created-date: current-block,
        funding-completion-date: u0,
        maturity-date: (+ current-block (* investment-term-months u2160)) ;; approximate blocks per month
      }
    )
    ;; Update counters
    (var-set investment-counter new-investment-id)
    (var-set total-investments (+ (var-get total-investments) u1))
    (ok new-investment-id)
  )
)

;; Make an investment
(define-public (make-investment (investment-id uint) (investment-amount uint))
  (let (
    (investment (unwrap! (map-get? investments { investment-id: investment-id }) (err err-not-found)))
    (investor (get-member-by-principal tx-sender))
    (current-block stacks-block-height)
  )
    ;; Validate investor exists
    (asserts! (is-some investor) (err err-not-found))
    (let ((investor-data (unwrap! investor (err err-not-found))))
      ;; Validate investment is open
      (asserts! (is-eq (get investment-status investment) "open") (err err-investment-closed))
      ;; Validate investment amount
      (asserts! (>= investment-amount (get minimum-investment investment)) (err err-invalid-input))
      (asserts! (<= investment-amount (get maximum-investment investment)) (err err-invalid-input))
      ;; Validate funding target not exceeded
      (asserts! (<= (+ (get current-funding investment) investment-amount) (get funding-target investment)) (err err-invalid-input))
      ;; In a real implementation, STX would be transferred here
      ;; Update investment record
      (map-set investments { investment-id: investment-id }
        (merge investment {
          current-funding: (+ (get current-funding investment) investment-amount),
          investor-count: (+ (get investor-count investment) u1),
          average-investment: (/ (+ (get current-funding investment) investment-amount) (+ (get investor-count investment) u1))
        })
      )
      ;; Create individual investment record
      (create-member-investment-record (get member-id investor-data) investment-id investment-amount current-block)
      ;; Update member investment statistics
      (update-member-investment-stats (get member-id investor-data) investment-amount)
      ;; Add to investment fund
      (var-set investment-fund (+ (var-get investment-fund) investment-amount))
      (ok investment-amount)
    )
  )
)

;; Repay loan installment
(define-public (repay-loan (loan-id uint) (payment-amount uint))
  (let (
    (loan (unwrap! (map-get? loans { loan-id: loan-id }) (err err-not-found)))
    (borrower (unwrap! (map-get? members { member-id: (get borrower-id loan) }) (err err-not-found)))
    (current-block stacks-block-height)
  )
    ;; Validate authorization
    (asserts! (is-eq tx-sender (get user borrower)) (err err-unauthorized))
    ;; Validate loan is active
    (asserts! (is-eq (get loan-status loan) "active") (err err-loan-not-active))
    ;; Validate payment amount
    (asserts! (> payment-amount u0) (err err-invalid-input))
    (asserts! (<= payment-amount (get remaining-balance loan)) (err err-invalid-input))
    ;; Process payment
    (let (
      (new-balance (- (get remaining-balance loan) payment-amount))
      (new-amount-repaid (+ (get amount-repaid loan) payment-amount))
      (new-payments-made (+ (get payments-made loan) u1))
      (loan-completed (is-eq new-balance u0))
    )
      ;; Update loan record
      (map-set loans { loan-id: loan-id }
        (merge loan {
          remaining-balance: new-balance,
          amount-repaid: new-amount-repaid,
          payments-made: new-payments-made,
          loan-status: (if loan-completed "completed" "active"),
          completion-date: (if loan-completed current-block u0)
        })
      )
      ;; Update member repayment statistics
      (update-member-repayment-stats (get borrower-id loan) payment-amount loan-completed)
      ;; Add to loan fund for future lending
      (var-set loan-fund (+ (var-get loan-fund) payment-amount))
      (ok payment-amount)
    )
  )
)

;; Read-only Functions

;; Get member information
(define-read-only (get-member (member-id uint))
  (map-get? members { member-id: member-id })
)

;; Get loan information
(define-read-only (get-loan (loan-id uint))
  (map-get? loans { loan-id: loan-id })
)

;; Get business information
(define-read-only (get-business (business-id uint))
  (map-get? businesses { business-id: business-id })
)

;; Get investment information
(define-read-only (get-investment (investment-id uint))
  (map-get? investments { investment-id: investment-id })
)

;; Get cooperative statistics
(define-read-only (get-cooperative-stats)
  {
    total-members: (var-get total-members),
    total-loans: (var-get total-loans),
    total-businesses: (var-get total-businesses),
    total-investments: (var-get total-investments),
    cooperative-fund: (var-get cooperative-fund),
    loan-fund: (var-get loan-fund),
    investment-fund: (var-get investment-fund),
    membership-fee: (var-get membership-fee),
    default-interest-rate: (var-get default-interest-rate)
  }
)

;; Private Functions

;; Get member by principal address
(define-private (get-member-by-principal (user-principal principal))
  (let (
    (member-id u1) ;; This would need proper implementation to find member by principal
  )
    ;; Simplified implementation - in reality would search through members
    (map-get? members { member-id: member-id })
  )
)

;; Calculate monthly loan payment
(define-private (calculate-monthly-payment (loan-amount uint) (annual-rate uint) (term-months uint))
  (let (
    (monthly-rate (/ annual-rate u1200)) ;; convert annual percentage to monthly decimal
    (payment-factor (/ (* loan-amount monthly-rate) (- u1 (pow (+ u1 monthly-rate) (- u0 term-months)))))
  )
    payment-factor ;; Simplified calculation
  )
)

;; Update member business success count
(define-private (update-member-business-success (member-id uint))
  (match (map-get? members { member-id: member-id })
    member (map-set members { member-id: member-id }
             (merge member {
               successful-businesses: (+ (get successful-businesses member) u1),
               last-activity: stacks-block-height
             })
           )
    false
  )
)

;; Create individual investment record
(define-private (create-member-investment-record (member-id uint) (investment-id uint) (amount uint) (date uint))
  ;; Simplified implementation - would need proper counter for investment records
  (let ((record-id u1))
    (map-set member-investments { investment-record-id: record-id }
      {
        member-id: member-id,
        investment-id: investment-id,
        investment-amount: amount,
        investment-date: date,
        shares-owned: u0,
        voting-weight: u0,
        expected-returns: u0,
        returns-received: u0,
        return-payments: u0,
        last-return-date: u0,
        investment-status: "active",
        satisfaction-rating: u0,
        reinvestment-preference: false
      }
    )
    true
  )
)

;; Update member investment statistics
(define-private (update-member-investment-stats (member-id uint) (amount uint))
  (match (map-get? members { member-id: member-id })
    member (map-set members { member-id: member-id }
             (merge member {
               investments-made: (+ (get investments-made member) u1),
               total-invested: (+ (get total-invested member) amount),
               last-activity: stacks-block-height
             })
           )
    false
  )
)

;; Update member repayment statistics
(define-private (update-member-repayment-stats (member-id uint) (payment-amount uint) (loan-completed bool))
  (match (map-get? members { member-id: member-id })
    member (map-set members { member-id: member-id }
             (merge member {
               total-repaid: (+ (get total-repaid member) payment-amount),
               active-loans: (if loan-completed (- (get active-loans member) u1) (get active-loans member)),
               payment-history: (if loan-completed u100 (get payment-history member)), ;; simplified
               last-activity: stacks-block-height
             })
           )
    false
  )
)

;; Calculate credit score based on payment history and financial behavior
(define-private (calculate-credit-score (member-id uint))
  (match (map-get? members { member-id: member-id })
    member (let (
             (payment-score (* (get payment-history member) u3)) ;; 300 points max
             (debt-ratio-score (if (> (get total-borrowed member) u0)
                                 (if (> (* (/ (get total-repaid member) (get total-borrowed member)) u300) u300) u300 (* (/ (get total-repaid member) (get total-borrowed member)) u300))
                                 u300))
             (activity-score u100) ;; simplified activity score
           )
           (+ payment-score debt-ratio-score activity-score)
         )
    u500 ;; default score
  )
)
