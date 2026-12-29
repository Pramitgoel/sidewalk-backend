require('dotenv').config()
const express = require('express')
const cors = require('cors')
const usersRouter = require('./routers/usersRouter')
const app = express()
const port = process.env.PORT || 3000
app.use(cors({ origin: process.env.FRONTEND_URL || true }))
app.use(express.json())
app.get('/', (_req, res) => res.json({ message: 'Sidewalk users API is running.' }))
app.use('/users', usersRouter)
app.use((_req, res) => res.status(404).json({ error: 'Route not found.' }))
if (require.main === module) app.listen(port, '0.0.0.0', () => console.log(`Sidewalk users API listening on port ${port}`))
module.exports = app
