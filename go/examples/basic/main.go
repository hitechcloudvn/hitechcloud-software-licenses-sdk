// Example: credentials come from HITECHCLOUD_TOKEN.
package main

import (
	"context"
	"fmt"
	"log"

	softwarelicenses "github.com/hitechcloudvn/hitechcloud-software-licenses-sdk/go"
)

func main() {
	client, err := softwarelicenses.NewClient(softwarelicenses.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.Services.Service(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
