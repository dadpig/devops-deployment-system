package test

import (
  "testing"
  "github.com/gruntwork-io/terratest/modules/k8s"
  "github.com/stretchr/testify/assert"
)

func TestNamespacesExist(t *testing.T) {
  options := k8s.NewKubectlOptions("", "~/.kube/config", "infra")

  nsList := []string{"infra", "apps"}
  for _, ns := range nsList {
    exists := k8s.NamespaceExists(t, options, ns)
    assert.True(t, exists, "Namespace %s should exist", ns)
  }
}