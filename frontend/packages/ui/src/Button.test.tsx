import { describe, it, expect } from 'vitest'
import { render, screen } from '@testing-library/react'
import { Button } from './Button'

describe('Button', () => {
  it('renders children correctly', () => {
    render(<Button>Click me</Button>)
    expect(screen.getByText('Click me')).toBeInTheDocument()
  })

  it('applies primary variant by default', () => {
    const { container } = render(<Button>Test</Button>)
    const button = container.querySelector('button') as HTMLButtonElement
    expect(button.style.backgroundColor).toBe('rgb(0, 123, 255)')
  })

  it('disables button when disabled prop is true', () => {
    const { container } = render(<Button disabled>Test</Button>)
    const button = container.querySelector('button') as HTMLButtonElement
    expect(button.disabled).toBe(true)
  })
})
