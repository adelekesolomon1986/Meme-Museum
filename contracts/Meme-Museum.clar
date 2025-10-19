;; Decentralized Meme Museum - Immutable collection of historically significant memes
;; A simple NFT contract for preserving meme history

(define-non-fungible-token meme-nft uint)

(define-data-var last-token-id uint u0)
(define-data-var contract-owner principal tx-sender)

(define-map meme-data 
  { token-id: uint }
  {
    title: (string-ascii 64),
    description: (string-ascii 256),
    image-uri: (string-ascii 256),
    creator: principal,
    year: uint,
    historical-significance: (string-ascii 512)
  }
)

(define-constant ERR_OWNER_ONLY (err u100))
(define-constant ERR_NOT_TOKEN_OWNER (err u101))
(define-constant ERR_TOKEN_NOT_FOUND (err u102))
(define-constant ERR_ALREADY_EXISTS (err u103))
(define-constant ERR_EMPTY_TITLE (err u104))
(define-constant ERR_INVALID_RECIPIENT (err u105))
(define-constant ERR_EMPTY_DESCRIPTION (err u106))
(define-constant ERR_EMPTY_IMAGE_URI (err u107))
(define-constant ERR_INVALID_YEAR (err u108))
(define-constant ERR_EMPTY_SIGNIFICANCE (err u109))
(define-constant ERR_SAME_OWNER (err u110))

(define-read-only (get-last-token-id)
  (var-get last-token-id)
)

(define-read-only (get-token-uri (token-id uint))
  (match (map-get? meme-data { token-id: token-id })
    meme-info (ok (some (get image-uri meme-info)))
    (ok none)
  )
)

(define-read-only (get-owner (token-id uint))
  (ok (nft-get-owner? meme-nft token-id))
)

(define-read-only (get-meme-data (token-id uint))
  (map-get? meme-data { token-id: token-id })
)

(define-read-only (get-contract-owner)
  (var-get contract-owner)
)

(define-public (transfer (token-id uint) (sender principal) (recipient principal))
  (begin
    (asserts! (is-eq tx-sender sender) ERR_NOT_TOKEN_OWNER)
    (asserts! (is-some (nft-get-owner? meme-nft token-id)) ERR_TOKEN_NOT_FOUND)
    (asserts! (not (is-eq sender recipient)) ERR_INVALID_RECIPIENT)
    (try! (nft-transfer? meme-nft token-id sender recipient))
    (ok true)
  )
)

(define-public (mint-meme 
  (recipient principal)
  (title (string-ascii 64))
  (description (string-ascii 256))
  (image-uri (string-ascii 256))
  (year uint)
  (historical-significance (string-ascii 512))
)
  (let
    (
      (token-id (+ (var-get last-token-id) u1))
    )
    (asserts! (is-eq tx-sender (var-get contract-owner)) ERR_OWNER_ONLY)
    (asserts! (> (len title) u0) ERR_EMPTY_TITLE)
    (asserts! (> (len description) u0) ERR_EMPTY_DESCRIPTION)
    (asserts! (> (len image-uri) u0) ERR_EMPTY_IMAGE_URI)
    (asserts! (and (>= year u1900) (<= year u2100)) ERR_INVALID_YEAR)
    (asserts! (> (len historical-significance) u0) ERR_EMPTY_SIGNIFICANCE)
    (asserts! (not (is-eq recipient tx-sender)) ERR_INVALID_RECIPIENT)
    (match (nft-mint? meme-nft token-id recipient)
      success (begin
        (map-set meme-data
          { token-id: token-id }
          {
            title: title,
            description: description,
            image-uri: image-uri,
            creator: tx-sender,
            year: year,
            historical-significance: historical-significance
          }
        )
        (var-set last-token-id token-id)
        (ok token-id)
      )
      error (err error)
    )
  )
)

(define-public (set-contract-owner (new-owner principal))
  (begin
    (asserts! (is-eq tx-sender (var-get contract-owner)) ERR_OWNER_ONLY)
    (asserts! (not (is-eq new-owner (var-get contract-owner))) ERR_SAME_OWNER)
    (ok (var-set contract-owner new-owner))
  )
)

(define-public (burn (token-id uint))
  (let
    (
      (owner (unwrap! (nft-get-owner? meme-nft token-id) ERR_TOKEN_NOT_FOUND))
    )
    (asserts! (is-eq tx-sender owner) ERR_NOT_TOKEN_OWNER)
    (map-delete meme-data { token-id: token-id })
    (nft-burn? meme-nft token-id owner)
  )
)