package models

import (
	"testing"

	"github.com/stretchr/testify/assert"
)

func TestQuotaPlanBeforeSave_RequiresBandwidth(t *testing.T) {
	plan := &QuotaPlan{Name: "Free"}
	err := plan.BeforeSave(nil)
	assert.ErrorIs(t, err, ErrInvalidPlanBandwidth)
}

func TestQuotaPlanBeforeSave_AcceptsBandwidth(t *testing.T) {
	plan := &QuotaPlan{Name: "Free", BandwidthBytesPerSec: 62_500_000}
	err := plan.BeforeSave(nil)
	assert.NoError(t, err)
}
