#!/usr/bin/env bun

/**
 * FizzBuzz implementation in TypeScript for Bun
 * Prints numbers 1-100, replacing multiples of 3 with "Fizz",
 * multiples of 5 with "Buzz", and multiples of both with "FizzBuzz"
 */

function fizzbuzz(max: number = 100): void {
  console.log(`🎉 FizzBuzz (1 to ${max})\n`);
  
  for (let i = 1; i <= max; i++) {
    let output = '';
    
    if (i % 3 === 0) output += 'Fizz';
    if (i % 5 === 0) output += 'Buzz';
    
    console.log(output || i);
  }
}

function main(): void {
  const args = process.argv.slice(2);
  const max = args.length > 0 ? parseInt(args[0], 10) : 100;
  
  if (isNaN(max) || max <= 0) {
    console.error('❌ Please provide a positive number');
    process.exit(1);
  }
  
  fizzbuzz(max);
}

// Run if this is the main module
if (import.meta.main) {
  main();
}

export { fizzbuzz };
