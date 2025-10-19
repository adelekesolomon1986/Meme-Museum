🏛️ Decentralized Meme Museum

Overview

The Decentralized Meme Museum is a Clarity-based smart contract designed to preserve and authenticate historically significant memes as immutable NFTs on the Stacks blockchain.
Each meme minted through this contract becomes a permanent part of digital history, ensuring creators are recognized and their contributions are forever accessible on-chain.

✨ Key Features

Immutable Meme NFTs: Each meme is represented as a unique non-fungible token (meme-nft) tied to detailed metadata.

Curated Historical Significance: Records title, description, image URI, creator, year, and historical context.

Ownership & Transfer: NFT owners can transfer or burn their memes, while minting is restricted to the contract owner.

Secure Access Control: Only the contract owner can mint or change ownership of the contract.

Data Transparency: On-chain storage ensures open and permanent access to meme metadata.

🧩 Contract Components
1. Data Structures

meme-nft: Defines the non-fungible token type.

meme-data: Stores detailed metadata for each meme.

last-token-id: Tracks the most recently minted token.

contract-owner: Stores the principal authorized to mint memes.

2. Error Codes
Code	Error	Meaning
u100	ERR_OWNER_ONLY	Action restricted to contract owner
u101	ERR_NOT_TOKEN_OWNER	Caller is not the NFT owner
u102	ERR_TOKEN_NOT_FOUND	NFT not found
u103	ERR_ALREADY_EXISTS	Token already exists
u104	ERR_EMPTY_TITLE	Meme title cannot be empty
u105	ERR_INVALID_RECIPIENT	Invalid or same recipient
u106	ERR_EMPTY_DESCRIPTION	Description required
u107	ERR_EMPTY_IMAGE_URI	Image URI required
u108	ERR_INVALID_YEAR	Year must be between 1900 and 2100
u109	ERR_EMPTY_SIGNIFICANCE	Historical significance required
u110	ERR_SAME_OWNER	New owner cannot be current owner

⚙️ Functions Overview

🔹 Read-Only Functions
Function	Description
get-last-token-id	Returns the last minted token ID
get-token-uri (token-id)	Returns the image URI for a meme
get-owner (token-id)	Returns the owner of a given NFT
get-meme-data (token-id)	Retrieves all metadata for a meme
get-contract-owner	Returns the contract owner’s principal

🔹 Public Functions
Function	Description
mint-meme (recipient title description image-uri year historical-significance)	Mints a new meme NFT (owner-only)
transfer (token-id sender recipient)	Transfers ownership of a meme
burn (token-id)	Burns a meme NFT (owner-only action by token holder)
set-contract-owner (new-owner)	Transfers contract ownership

🛡️ Access Control

Only the contract owner can mint new memes or transfer contract ownership.

Only token owners can transfer or burn their NFTs.

Validation ensures all meme metadata fields are properly filled and logically valid.

📦 Deployment

Deploy using the Stacks CLI
 or your preferred development environment.

Example deployment command:

clarinet deploy

🧠 Example Usage
Mint a Meme
(contract-call? .meme-museum mint-meme
    'SP2C2M2H3FJVRZ2PQY4JYQ0B2ZB5EXAMPLE
    "Doge"
    "A legendary meme symbolizing crypto culture"
    "https://example.com/doge.png"
    u2013
    "Represents the rise of meme-based value and internet culture."
)

Get Meme Data
(contract-call? .meme-museum get-meme-data u1)

Transfer Meme
(contract-call? .meme-museum transfer u1 tx-sender 'SP3XYZ...)

License
MIT License — free to use, modify, and build upon for preserving meme culture in a decentralized way.