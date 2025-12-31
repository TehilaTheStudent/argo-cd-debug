package main

import (
	"encoding/json"
	"fmt"
	"io"
	"log"
	"net/http"
	"time"
)

// ANSI color codes
const (
	Reset    = "\033[0m"
	Red      = "\033[31m"
	Green    = "\033[32m"
	Yellow   = "\033[33m"
	Blue     = "\033[34m"
	Magenta  = "\033[35m"
	Cyan     = "\033[36m"
	White    = "\033[37m"
	Bold     = "\033[1m"
	BgRed    = "\033[41m"
	BgGreen  = "\033[42m"
	BgYellow = "\033[43m"
	BgBlue   = "\033[44m"
)

type Notification struct {
	App            string `json:"app"`
	Namespace      string `json:"namespace"`
	SyncStatus     string `json:"sync_status"`
	HealthStatus   string `json:"health_status"`
	OperationPhase string `json:"operation_phase,omitempty"`
	Message        string `json:"message"`
}

func getSyncStatusColor(status string) string {
	switch status {
	case "Synced":
		return Green
	case "OutOfSync":
		return Yellow
	case "Unknown":
		return Magenta
	default:
		return White
	}
}

func getHealthStatusColor(status string) string {
	switch status {
	case "Healthy":
		return Green
	case "Progressing":
		return Cyan
	case "Degraded":
		return Red
	case "Suspended":
		return Yellow
	case "Missing":
		return Magenta
	case "Unknown":
		return Magenta
	default:
		return White
	}
}

func getOperationPhaseColor(phase string) string {
	switch phase {
	case "Succeeded":
		return Green
	case "Running":
		return Cyan
	case "Failed":
		return Red
	case "Error":
		return Red
	case "Terminating":
		return Yellow
	default:
		return White
	}
}

func main() {
	http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		body, _ := io.ReadAll(r.Body)

		var notif Notification
		json.Unmarshal(body, &notif)

		fmt.Println()
		fmt.Printf("%s%s╔══════════════════════════════════════════════════════════════╗%s\n", Bold, Blue, Reset)
		fmt.Printf("%s%s║            NOTIFICATION RECEIVED                             ║%s\n", Bold, Blue, Reset)
		fmt.Printf("%s%s╚══════════════════════════════════════════════════════════════╝%s\n", Bold, Blue, Reset)
		fmt.Printf("%sTime:%s      %s\n", Bold, Reset, time.Now().Format(time.RFC3339))
		fmt.Printf("%sApp:%s       %s%s%s\n", Bold, Reset, Cyan, notif.App, Reset)
		fmt.Printf("%sNamespace:%s %s\n", Bold, Reset, notif.Namespace)

		// Sync Status with color
		syncColor := getSyncStatusColor(notif.SyncStatus)
		fmt.Printf("%sSync:%s      %s%s%s\n", Bold, Reset, syncColor, notif.SyncStatus, Reset)

		// Health Status with color
		healthColor := getHealthStatusColor(notif.HealthStatus)
		fmt.Printf("%sHealth:%s    %s%s%s\n", Bold, Reset, healthColor, notif.HealthStatus, Reset)

		// Operation Phase (if exists)
		if notif.OperationPhase != "" {
			phaseColor := getOperationPhaseColor(notif.OperationPhase)
			fmt.Printf("%sPhase:%s     %s%s%s\n", Bold, Reset, phaseColor, notif.OperationPhase, Reset)
		}

		fmt.Printf("%sMessage:%s   %s\n", Bold, Reset, notif.Message)
		fmt.Printf("%s%s──────────────────────────────────────────────────────────────────%s\n", Bold, Blue, Reset)
		fmt.Println()

		w.WriteHeader(http.StatusOK)
		fmt.Fprintf(w, "OK")
	})

	port := ":8912"
	fmt.Printf("%s%sWebhook receiver listening on http://localhost%s%s\n", Bold, Green, port, Reset)
	log.Fatal(http.ListenAndServe(port, nil))
}
