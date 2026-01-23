const { Pool } = require('pg')
const { db_user, db_pass, db_host, db_db, db_port } = require('./config.json')

const pool = new Pool({
  host: db_host,
  user: db_user,
  password: db_pass,
  database: db_db,
  port: db_port,
  max: 20,
  idleTimeoutMillis: 30000,
  connectionTimeoutMillis: 2000,
  maxLifetimeSeconds: 60
})

module.exports = pool