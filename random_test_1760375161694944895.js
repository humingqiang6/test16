import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

test('renders greeting with name', () => {
  render(<MyComponent name="Alice" />);
  const headingElement = screen.getByText(/hello, alice!/i);
  expect(headingElement).toBeInTheDocument();
});

test('renders list of items', () => {
  const testItems = ['Apple', 'Banana', 'Cherry'];
  render(<MyComponent name="Bob" items={testItems} />);
  testItems.forEach(item => {
    const listItem = screen.getByText(item);
    expect(listItem).toBeInTheDocument();
  });
});

test('renders no list items if items prop is empty', () => {
  render(<MyComponent name="Charlie" items={[]} />);
  const listItems = screen.queryAllByRole('listitem');
  expect(listItems.length).toBe(0);
});