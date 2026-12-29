#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Form
    import Resend
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ResendContracts.API.Emails.Batch.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Emails.Batch.Create.route) }
            Self.record("ResendContracts.API.Emails.Attachments.GetEmailIdQuery.route", expected: 4) { Benchmark.consume(ResendContracts.API.Emails.Attachments.GetEmailIdQuery.route) }
            Self.record("ResendContracts.API.Emails.Attachments.GetEmailIdAttachmentId.route", expected: 4) { Benchmark.consume(ResendContracts.API.Emails.Attachments.GetEmailIdAttachmentId.route) }
            Self.record("ResendContracts.API.Emails.Receiving.Attachments.GetEmailIdQuery.route", expected: 3) {
                Benchmark.consume(ResendContracts.API.Emails.Receiving.Attachments.GetEmailIdQuery.route)
            }
            Self.record("ResendContracts.API.Emails.Receiving.Attachments.GetEmailIdAttachmentId.route", expected: 3) {
                Benchmark.consume(ResendContracts.API.Emails.Receiving.Attachments.GetEmailIdAttachmentId.route)
            }
            Self.record("ResendContracts.API.Emails.Receiving.GetQuery.route", expected: 2) { Benchmark.consume(ResendContracts.API.Emails.Receiving.GetQuery.route) }
            Self.record("ResendContracts.API.Emails.Receiving.GetEmailId.route", expected: 2) { Benchmark.consume(ResendContracts.API.Emails.Receiving.GetEmailId.route) }
            Self.record("ResendContracts.API.Emails.Metrics.Get.route", expected: 2) { Benchmark.consume(ResendContracts.API.Emails.Metrics.Get.route) }
            Self.record("ResendContracts.API.Emails.GetQuery.route", expected: 2) { Benchmark.consume(ResendContracts.API.Emails.GetQuery.route) }
            Self.record("ResendContracts.API.Emails.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Emails.Create.route) }
            Self.record("ResendContracts.API.Emails.GetEmailId.route", expected: 3) { Benchmark.consume(ResendContracts.API.Emails.GetEmailId.route) }
            Self.record("ResendContracts.API.Emails.Update.route", expected: 2) { Benchmark.consume(ResendContracts.API.Emails.Update.route) }
            Self.record("ResendContracts.API.Emails.Cancel.route", expected: 3) { Benchmark.consume(ResendContracts.API.Emails.Cancel.route) }
            Self.record("ResendContracts.API.Emails.Share.route", expected: 3) { Benchmark.consume(ResendContracts.API.Emails.Share.route) }
            Self.record("ResendContracts.API.Domains.ConnectLink.Get.route", expected: 3) { Benchmark.consume(ResendContracts.API.Domains.ConnectLink.Get.route) }
            Self.record("ResendContracts.API.Domains.Claim.Verify.Create.route", expected: 3) { Benchmark.consume(ResendContracts.API.Domains.Claim.Verify.Create.route) }
            Self.record("ResendContracts.API.Domains.Claim.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Domains.Claim.Create.route) }
            Self.record("ResendContracts.API.Domains.Claim.Get.route", expected: 3) { Benchmark.consume(ResendContracts.API.Domains.Claim.Get.route) }
            Self.record("ResendContracts.API.Domains.GetQuery.route", expected: 2) { Benchmark.consume(ResendContracts.API.Domains.GetQuery.route) }
            Self.record("ResendContracts.API.Domains.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Domains.Create.route) }
            Self.record("ResendContracts.API.Domains.GetDomainId.route", expected: 2) { Benchmark.consume(ResendContracts.API.Domains.GetDomainId.route) }
            Self.record("ResendContracts.API.Domains.Update.route", expected: 2) { Benchmark.consume(ResendContracts.API.Domains.Update.route) }
            Self.record("ResendContracts.API.Domains.Delete.route", expected: 2) { Benchmark.consume(ResendContracts.API.Domains.Delete.route) }
            Self.record("ResendContracts.API.Domains.Verify.route", expected: 3) { Benchmark.consume(ResendContracts.API.Domains.Verify.route) }
            Self.record("ResendContracts.API.Domains.Forge.route", expected: 3) { Benchmark.consume(ResendContracts.API.Domains.Forge.route) }
            Self.record("ResendContracts.API.ApiKeys.Get.route", expected: 2) { Benchmark.consume(ResendContracts.API.ApiKeys.Get.route) }
            Self.record("ResendContracts.API.ApiKeys.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.ApiKeys.Create.route) }
            Self.record("ResendContracts.API.ApiKeys.Update.route", expected: 2) { Benchmark.consume(ResendContracts.API.ApiKeys.Update.route) }
            Self.record("ResendContracts.API.ApiKeys.Delete.route", expected: 2) { Benchmark.consume(ResendContracts.API.ApiKeys.Delete.route) }
            Self.record("ResendContracts.API.Oauth.Grants.Get.route", expected: 2) { Benchmark.consume(ResendContracts.API.Oauth.Grants.Get.route) }
            Self.record("ResendContracts.API.Oauth.Grants.Delete.route", expected: 2) { Benchmark.consume(ResendContracts.API.Oauth.Grants.Delete.route) }
            Self.record("ResendContracts.API.SecurityChecks.Recheck.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.SecurityChecks.Recheck.Create.route) }
            Self.record("ResendContracts.API.SecurityChecks.Findings.List.route", expected: 3) { Benchmark.consume(ResendContracts.API.SecurityChecks.Findings.List.route) }
            Self.record("ResendContracts.API.SecurityChecks.List.route", expected: 2) { Benchmark.consume(ResendContracts.API.SecurityChecks.List.route) }
            Self.record("ResendContracts.API.SecurityChecks.Get.route", expected: 2) { Benchmark.consume(ResendContracts.API.SecurityChecks.Get.route) }
            Self.record("ResendContracts.API.Templates.GetQuery.route", expected: 2) { Benchmark.consume(ResendContracts.API.Templates.GetQuery.route) }
            Self.record("ResendContracts.API.Templates.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Templates.Create.route) }
            Self.record("ResendContracts.API.Templates.GetId.route", expected: 2) { Benchmark.consume(ResendContracts.API.Templates.GetId.route) }
            Self.record("ResendContracts.API.Templates.Update.route", expected: 2) { Benchmark.consume(ResendContracts.API.Templates.Update.route) }
            Self.record("ResendContracts.API.Templates.Delete.route", expected: 2) { Benchmark.consume(ResendContracts.API.Templates.Delete.route) }
            Self.record("ResendContracts.API.Templates.Publish.route", expected: 3) { Benchmark.consume(ResendContracts.API.Templates.Publish.route) }
            Self.record("ResendContracts.API.Templates.Duplicate.route", expected: 3) { Benchmark.consume(ResendContracts.API.Templates.Duplicate.route) }
            Self.record("ResendContracts.API.Audiences.Get.route", expected: 2) { Benchmark.consume(ResendContracts.API.Audiences.Get.route) }
            Self.record("ResendContracts.API.Audiences.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Audiences.Create.route) }
            Self.record("ResendContracts.API.Audiences.GetId.route", expected: 2) { Benchmark.consume(ResendContracts.API.Audiences.GetId.route) }
            Self.record("ResendContracts.API.Audiences.Delete.route", expected: 2) { Benchmark.consume(ResendContracts.API.Audiences.Delete.route) }
            Self.record("ResendContracts.API.Contacts.Imports.GetQuery.route", expected: 2) { Benchmark.consume(ResendContracts.API.Contacts.Imports.GetQuery.route) }
            Self.record("ResendContracts.API.Contacts.Imports.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Contacts.Imports.Create.route) }
            Self.record("ResendContracts.API.Contacts.Imports.GetId.route", expected: 2) { Benchmark.consume(ResendContracts.API.Contacts.Imports.GetId.route) }
            Self.record("ResendContracts.API.Contacts.Segments.Get.route", expected: 4) { Benchmark.consume(ResendContracts.API.Contacts.Segments.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ResendContracts.API.Contacts.Segments.Update.route", expected: 3) { Benchmark.consume(ResendContracts.API.Contacts.Segments.Update.route) }
            Self.record("ResendContracts.API.Contacts.Segments.Delete.route", expected: 3) { Benchmark.consume(ResendContracts.API.Contacts.Segments.Delete.route) }
            Self.record("ResendContracts.API.Contacts.Topics.Get.route", expected: 4) { Benchmark.consume(ResendContracts.API.Contacts.Topics.Get.route) }
            Self.record("ResendContracts.API.Contacts.Topics.Update.route", expected: 3) { Benchmark.consume(ResendContracts.API.Contacts.Topics.Update.route) }
            Self.record("ResendContracts.API.Contacts.GetQuery.route", expected: 2) { Benchmark.consume(ResendContracts.API.Contacts.GetQuery.route) }
            Self.record("ResendContracts.API.Contacts.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Contacts.Create.route) }
            Self.record("ResendContracts.API.Contacts.GetId.route", expected: 3) { Benchmark.consume(ResendContracts.API.Contacts.GetId.route) }
            Self.record("ResendContracts.API.Contacts.Update.route", expected: 2) { Benchmark.consume(ResendContracts.API.Contacts.Update.route) }
            Self.record("ResendContracts.API.Contacts.Delete.route", expected: 2) { Benchmark.consume(ResendContracts.API.Contacts.Delete.route) }
            Self.record("ResendContracts.API.Broadcasts.Recipients.Get.route", expected: 3) { Benchmark.consume(ResendContracts.API.Broadcasts.Recipients.Get.route) }
            Self.record("ResendContracts.API.Broadcasts.ClickedLinks.Get.route", expected: 3) { Benchmark.consume(ResendContracts.API.Broadcasts.ClickedLinks.Get.route) }
            Self.record("ResendContracts.API.Broadcasts.GetQuery.route", expected: 2) { Benchmark.consume(ResendContracts.API.Broadcasts.GetQuery.route) }
            Self.record("ResendContracts.API.Broadcasts.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Broadcasts.Create.route) }
            Self.record("ResendContracts.API.Broadcasts.GetId.route", expected: 2) { Benchmark.consume(ResendContracts.API.Broadcasts.GetId.route) }
            Self.record("ResendContracts.API.Broadcasts.Update.route", expected: 2) { Benchmark.consume(ResendContracts.API.Broadcasts.Update.route) }
            Self.record("ResendContracts.API.Broadcasts.Delete.route", expected: 2) { Benchmark.consume(ResendContracts.API.Broadcasts.Delete.route) }
            Self.record("ResendContracts.API.Broadcasts.Send.route", expected: 3) { Benchmark.consume(ResendContracts.API.Broadcasts.Send.route) }
            Self.record("ResendContracts.API.Broadcasts.Cancel.route", expected: 3) { Benchmark.consume(ResendContracts.API.Broadcasts.Cancel.route) }
            Self.record("ResendContracts.API.Broadcasts.Duplicate.route", expected: 3) { Benchmark.consume(ResendContracts.API.Broadcasts.Duplicate.route) }
            Self.record("ResendContracts.API.Webhooks.SigningSecret.Rotate.Create.route", expected: 3) { Benchmark.consume(ResendContracts.API.Webhooks.SigningSecret.Rotate.Create.route) }
            Self.record("ResendContracts.API.Webhooks.Events.Attempts.Get.route", expected: 4) { Benchmark.consume(ResendContracts.API.Webhooks.Events.Attempts.Get.route) }
            Self.record("ResendContracts.API.Webhooks.Events.GetWebhookIdQuery.route", expected: 3) { Benchmark.consume(ResendContracts.API.Webhooks.Events.GetWebhookIdQuery.route) }
            Self.record("ResendContracts.API.Webhooks.Events.GetWebhookIdEventId.route", expected: 3) { Benchmark.consume(ResendContracts.API.Webhooks.Events.GetWebhookIdEventId.route) }
            Self.record("ResendContracts.API.Webhooks.Events.Replay.route", expected: 4) { Benchmark.consume(ResendContracts.API.Webhooks.Events.Replay.route) }
            Self.record("ResendContracts.API.Webhooks.GetQuery.route", expected: 2) { Benchmark.consume(ResendContracts.API.Webhooks.GetQuery.route) }
            Self.record("ResendContracts.API.Webhooks.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Webhooks.Create.route) }
            Self.record("ResendContracts.API.Webhooks.GetWebhookId.route", expected: 2) { Benchmark.consume(ResendContracts.API.Webhooks.GetWebhookId.route) }
            Self.record("ResendContracts.API.Webhooks.Update.route", expected: 2) { Benchmark.consume(ResendContracts.API.Webhooks.Update.route) }
            Self.record("ResendContracts.API.Webhooks.Delete.route", expected: 2) { Benchmark.consume(ResendContracts.API.Webhooks.Delete.route) }
            Self.record("ResendContracts.API.Segments.Contacts.Get.route", expected: 3) { Benchmark.consume(ResendContracts.API.Segments.Contacts.Get.route) }
            Self.record("ResendContracts.API.Segments.GetQuery.route", expected: 2) { Benchmark.consume(ResendContracts.API.Segments.GetQuery.route) }
            Self.record("ResendContracts.API.Segments.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Segments.Create.route) }
            Self.record("ResendContracts.API.Segments.GetId.route", expected: 2) { Benchmark.consume(ResendContracts.API.Segments.GetId.route) }
            Self.record("ResendContracts.API.Segments.Update.route", expected: 2) { Benchmark.consume(ResendContracts.API.Segments.Update.route) }
            Self.record("ResendContracts.API.Segments.Delete.route", expected: 2) { Benchmark.consume(ResendContracts.API.Segments.Delete.route) }
            Self.record("ResendContracts.API.Topics.GetQuery.route", expected: 2) { Benchmark.consume(ResendContracts.API.Topics.GetQuery.route) }
            Self.record("ResendContracts.API.Topics.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Topics.Create.route) }
            Self.record("ResendContracts.API.Topics.GetId.route", expected: 2) { Benchmark.consume(ResendContracts.API.Topics.GetId.route) }
            Self.record("ResendContracts.API.Topics.Update.route", expected: 2) { Benchmark.consume(ResendContracts.API.Topics.Update.route) }
            Self.record("ResendContracts.API.Topics.Delete.route", expected: 2) { Benchmark.consume(ResendContracts.API.Topics.Delete.route) }
            Self.record("ResendContracts.API.ContactProperties.GetQuery.route", expected: 2) { Benchmark.consume(ResendContracts.API.ContactProperties.GetQuery.route) }
            Self.record("ResendContracts.API.ContactProperties.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.ContactProperties.Create.route) }
            Self.record("ResendContracts.API.ContactProperties.GetId.route", expected: 2) { Benchmark.consume(ResendContracts.API.ContactProperties.GetId.route) }
            Self.record("ResendContracts.API.ContactProperties.Update.route", expected: 2) { Benchmark.consume(ResendContracts.API.ContactProperties.Update.route) }
            Self.record("ResendContracts.API.ContactProperties.Delete.route", expected: 2) { Benchmark.consume(ResendContracts.API.ContactProperties.Delete.route) }
            Self.record("ResendContracts.API.Logs.GetQuery.route", expected: 2) { Benchmark.consume(ResendContracts.API.Logs.GetQuery.route) }
            Self.record("ResendContracts.API.Logs.GetLogId.route", expected: 2) { Benchmark.consume(ResendContracts.API.Logs.GetLogId.route) }
            Self.record("ResendContracts.API.Automations.Runs.GetAutomationIdQuery.route", expected: 3) { Benchmark.consume(ResendContracts.API.Automations.Runs.GetAutomationIdQuery.route) }
            Self.record("ResendContracts.API.Automations.Runs.GetAutomationIdRunId.route", expected: 3) { Benchmark.consume(ResendContracts.API.Automations.Runs.GetAutomationIdRunId.route) }
            Self.record("ResendContracts.API.Automations.Runs.Cancel.route", expected: 4) { Benchmark.consume(ResendContracts.API.Automations.Runs.Cancel.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("ResendContracts.API.Automations.Runs.Retry.route", expected: 4) { Benchmark.consume(ResendContracts.API.Automations.Runs.Retry.route) }
            Self.record("ResendContracts.API.Automations.GetQuery.route", expected: 2) { Benchmark.consume(ResendContracts.API.Automations.GetQuery.route) }
            Self.record("ResendContracts.API.Automations.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Automations.Create.route) }
            Self.record("ResendContracts.API.Automations.GetAutomationId.route", expected: 2) { Benchmark.consume(ResendContracts.API.Automations.GetAutomationId.route) }
            Self.record("ResendContracts.API.Automations.Update.route", expected: 2) { Benchmark.consume(ResendContracts.API.Automations.Update.route) }
            Self.record("ResendContracts.API.Automations.Delete.route", expected: 2) { Benchmark.consume(ResendContracts.API.Automations.Delete.route) }
            Self.record("ResendContracts.API.Automations.Duplicate.route", expected: 3) { Benchmark.consume(ResendContracts.API.Automations.Duplicate.route) }
            Self.record("ResendContracts.API.Automations.Stop.route", expected: 3) { Benchmark.consume(ResendContracts.API.Automations.Stop.route) }
            Self.record("ResendContracts.API.Events.Send.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Events.Send.Create.route) }
            Self.record("ResendContracts.API.Events.GetQuery.route", expected: 2) { Benchmark.consume(ResendContracts.API.Events.GetQuery.route) }
            Self.record("ResendContracts.API.Events.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Events.Create.route) }
            Self.record("ResendContracts.API.Events.GetIdentifier.route", expected: 2) { Benchmark.consume(ResendContracts.API.Events.GetIdentifier.route) }
            Self.record("ResendContracts.API.Events.Update.route", expected: 2) { Benchmark.consume(ResendContracts.API.Events.Update.route) }
            Self.record("ResendContracts.API.Events.Delete.route", expected: 2) { Benchmark.consume(ResendContracts.API.Events.Delete.route) }
            Self.record("ResendContracts.API.Suppressions.Batch.Add.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Suppressions.Batch.Add.Create.route) }
            Self.record("ResendContracts.API.Suppressions.Batch.Remove.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Suppressions.Batch.Remove.Create.route) }
            Self.record("ResendContracts.API.Suppressions.GetQuery.route", expected: 2) { Benchmark.consume(ResendContracts.API.Suppressions.GetQuery.route) }
            Self.record("ResendContracts.API.Suppressions.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Suppressions.Create.route) }
            Self.record("ResendContracts.API.Suppressions.GetSuppression.route", expected: 2) { Benchmark.consume(ResendContracts.API.Suppressions.GetSuppression.route) }
            Self.record("ResendContracts.API.Suppressions.Delete.route", expected: 2) { Benchmark.consume(ResendContracts.API.Suppressions.Delete.route) }
            Self.record("ResendContracts.API.Usage.Get.route", expected: 2) { Benchmark.consume(ResendContracts.API.Usage.Get.route) }
            Self.record("ResendContracts.API.Inboxes.Agent.Get.route", expected: 3) { Benchmark.consume(ResendContracts.API.Inboxes.Agent.Get.route) }
            Self.record("ResendContracts.API.Inboxes.Agent.Update.route", expected: 3) { Benchmark.consume(ResendContracts.API.Inboxes.Agent.Update.route) }
            Self.record("ResendContracts.API.Inboxes.Labels.Get.route", expected: 3) { Benchmark.consume(ResendContracts.API.Inboxes.Labels.Get.route) }
            Self.record("ResendContracts.API.Inboxes.Labels.Create.route", expected: 3) { Benchmark.consume(ResendContracts.API.Inboxes.Labels.Create.route) }
            Self.record("ResendContracts.API.Inboxes.Labels.Update.route", expected: 3) { Benchmark.consume(ResendContracts.API.Inboxes.Labels.Update.route) }
            Self.record("ResendContracts.API.Inboxes.Labels.Delete.route", expected: 3) { Benchmark.consume(ResendContracts.API.Inboxes.Labels.Delete.route) }
            Self.record("ResendContracts.API.Inboxes.Threads.Search.Get.route", expected: 3) { Benchmark.consume(ResendContracts.API.Inboxes.Threads.Search.Get.route) }
            Self.record("ResendContracts.API.Inboxes.Threads.Labels.Create.route", expected: 4) { Benchmark.consume(ResendContracts.API.Inboxes.Threads.Labels.Create.route) }
            Self.record("ResendContracts.API.Inboxes.Threads.Labels.Replace.route", expected: 4) { Benchmark.consume(ResendContracts.API.Inboxes.Threads.Labels.Replace.route) }
            Self.record("ResendContracts.API.Inboxes.Threads.Labels.Delete.route", expected: 4) { Benchmark.consume(ResendContracts.API.Inboxes.Threads.Labels.Delete.route) }
            Self.record("ResendContracts.API.Inboxes.Threads.Emails.GetInboxIdThreadIdQuery.route", expected: 4) {
                Benchmark.consume(ResendContracts.API.Inboxes.Threads.Emails.GetInboxIdThreadIdQuery.route)
            }
            Self.record("ResendContracts.API.Inboxes.Threads.Emails.GetInboxIdThreadIdEmailId.route", expected: 4) {
                Benchmark.consume(ResendContracts.API.Inboxes.Threads.Emails.GetInboxIdThreadIdEmailId.route)
            }
            Self.record("ResendContracts.API.Inboxes.Threads.Emails.Reply.route", expected: 5) { Benchmark.consume(ResendContracts.API.Inboxes.Threads.Emails.Reply.route) }
            Self.record("ResendContracts.API.Inboxes.Threads.Emails.Forward.route", expected: 5) { Benchmark.consume(ResendContracts.API.Inboxes.Threads.Emails.Forward.route) }
            Self.record("ResendContracts.API.Inboxes.Threads.GetInboxIdQuery.route", expected: 3) { Benchmark.consume(ResendContracts.API.Inboxes.Threads.GetInboxIdQuery.route) }
            Self.record("ResendContracts.API.Inboxes.Threads.GetInboxIdThreadId.route", expected: 4) { Benchmark.consume(ResendContracts.API.Inboxes.Threads.GetInboxIdThreadId.route) }
            Self.record("ResendContracts.API.Inboxes.Threads.Update.route", expected: 3) { Benchmark.consume(ResendContracts.API.Inboxes.Threads.Update.route) }
            Self.record("ResendContracts.API.Inboxes.Threads.Delete.route", expected: 3) { Benchmark.consume(ResendContracts.API.Inboxes.Threads.Delete.route) }
            Self.record("ResendContracts.API.Inboxes.Drafts.GetInboxIdQuery.route", expected: 3) { Benchmark.consume(ResendContracts.API.Inboxes.Drafts.GetInboxIdQuery.route) }
            Self.record("ResendContracts.API.Inboxes.Drafts.Create.route", expected: 3) { Benchmark.consume(ResendContracts.API.Inboxes.Drafts.Create.route) }
            Self.record("ResendContracts.API.Inboxes.Drafts.GetInboxIdDraftId.route", expected: 3) { Benchmark.consume(ResendContracts.API.Inboxes.Drafts.GetInboxIdDraftId.route) }
            Self.record("ResendContracts.API.Inboxes.Drafts.Update.route", expected: 3) { Benchmark.consume(ResendContracts.API.Inboxes.Drafts.Update.route) }
            Self.record("ResendContracts.API.Inboxes.Drafts.Delete.route", expected: 3) { Benchmark.consume(ResendContracts.API.Inboxes.Drafts.Delete.route) }
            Self.record("ResendContracts.API.Inboxes.Drafts.Send.route", expected: 4) { Benchmark.consume(ResendContracts.API.Inboxes.Drafts.Send.route) }
            Self.record("ResendContracts.API.Inboxes.GetQuery.route", expected: 2) { Benchmark.consume(ResendContracts.API.Inboxes.GetQuery.route) }
            Self.record("ResendContracts.API.Inboxes.Create.route", expected: 2) { Benchmark.consume(ResendContracts.API.Inboxes.Create.route) }
            Self.record("ResendContracts.API.Inboxes.GetInboxId.route", expected: 2) { Benchmark.consume(ResendContracts.API.Inboxes.GetInboxId.route) }
            Self.record("ResendContracts.API.Inboxes.Update.route", expected: 2) { Benchmark.consume(ResendContracts.API.Inboxes.Update.route) }
            Self.record("ResendContracts.API.Inboxes.Delete.route", expected: 2) { Benchmark.consume(ResendContracts.API.Inboxes.Delete.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("Resend.Joined.Fields.shape", expected: 2) { Benchmark.consume(Resend.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Resend.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(Resend.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Resend.Joined.Fields.parse(_:)", expected: 3) { do { Benchmark.consume(try Resend.Joined<Swift.Int64>.fields.parse(&node)) } catch {} }
            }
            do {
                var node = Form.Node.empty
                let joined: Resend.Joined<Swift.Int64> = [1, 2]
                Self.record("Resend.Joined.Fields.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try Resend.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {} }
            }
        }
    }
#endif
