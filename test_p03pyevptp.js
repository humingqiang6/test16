const assert = require('assert');
const add = require('./add');

describe('Add Function', function() {
  it('should add two positive numbers correctly', function() {
    assert.strictEqual(add(2, 3), 5);
  });

  it('should add two negative numbers correctly', function() {
    assert.strictEqual(add(-2, -3), -5);
  });
});