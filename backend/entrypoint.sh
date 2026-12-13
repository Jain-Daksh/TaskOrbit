#!/bin/sh

set -e

echo "================================"
echo "Starting TaskOrbit Backend"
echo "================================"

echo "Generating Prisma Client..."
npx prisma generate

echo "Running Prisma migrations..."
npx prisma migrate deploy

echo "Starting development server..."
exec npm run dev
