function greet(name) {
  return `Hello, ${name}! Welcome to the project.`;
}

function formatDate(date) {
  return date.toISOString().split('T')[0];
}

module.exports = { greet, formatDate };
