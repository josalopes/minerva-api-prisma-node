-- @param {String} $1:name
-- @param {String} $2:email
-- @param {String} $3:password_hash
-- @param {Int} $4:userRootSeed

insert into "user" (
    name,
    email,
    password_hash,
    login
)
values (
    $1,
    $2,
    $3,
    $4 + nextval('seed_login')
)