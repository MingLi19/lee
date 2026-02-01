import { useState, useEffect } from 'react'
import { Button } from 'ui'

interface Message {
  message: string
  timestamp: string
}

function App() {
  const [data, setData] = useState<Message | null>(null)
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)

  const fetchData = async () => {
    setLoading(true)
    setError(null)
    try {
      const response = await fetch('/api/hello')
      if (!response.ok) {
        throw new Error(`HTTP error! status: ${response.status}`)
      }
      const json = await response.json()
      setData(json)
    } catch (e) {
      setError(e instanceof Error ? e.message : 'Unknown error')
    } finally {
      setLoading(false)
    }
  }

  return (
    <div style={{ padding: '2rem', maxWidth: '800px', margin: '0 auto' }}>
      <h1>Frontend + Backend Microservices</h1>
      <p>This is a React application connected to a FastAPI backend.</p>

      <Button onClick={fetchData} disabled={loading}>
        {loading ? 'Loading...' : 'Fetch Data from Backend'}
      </Button>

      {error && (
        <div style={{ color: 'red', marginTop: '1rem' }}>
          <strong>Error:</strong> {error}
        </div>
      )}

      {data && (
        <div style={{ marginTop: '1rem', padding: '1rem', background: '#f5f5f5', borderRadius: '4px' }}>
          <h3>Response from Backend:</h3>
          <p><strong>Message:</strong> {data.message}</p>
          <p><strong>Timestamp:</strong> {data.timestamp}</p>
        </div>
      )}
    </div>
  )
}

export default App
