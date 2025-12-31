#!/bin/bash
# Run webhook receiver for testing notifications
cd "$(dirname "$0")"
go run webhook-receiver.go
