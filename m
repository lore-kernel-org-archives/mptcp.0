Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.120
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798783300;
	b=Flewh4foLFp9GUgiOgdnqKcKCTxnU0Ple5C6S2kGDGbjtEdnUwA+HjOtRoyTk+0/B3JX
	 suEmM0u2iTAGbVNuP+6jaHIoeKBdWmqFbLXasu5qWZxiNPed27BqHNm5mILAbLRt89bBp
	 jkUAcnjZbAi0IE3djnuUPLFYCUfWTj+2zS+wdx3SKsIUhatxPyQXhCDRLMg8tpyPY20NZ
	 9wZbOvwIjcbl6YokBgqKA3MpheVTpamMiEqlLwyodeU3YUbAsA6LRuPT4g/bQGnNMvoII
	 oL4VPFpX1b41EcQ8+LuKkuVmMrzB4LGGn/8Z64dWAKedJc8KIUk9SPVTSyZ11eOSv3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798783300;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=1oZ6fh9uVx98pyRclblJrQDQW9F2lT98XB9JnxYfGvE=;
	b=3UqVxmwd3NM9q7ciAR8jr6BhtOcPxPHFKec08hzgtCraRpNKIYo4xrNDFWbik4QqcGvX
	 ndkhgAZXpaB2h+nscS3RtVtiBvcbmIoBYBkTdONSIMjaXv3Qe5XHhsSl9/s77S5Eu9Kn1
	 foyrfdsg5V8vFOU07rND0JtF611XbHPMMlbuSyKaLMs9aNHEqfXZimhM4hB+Vfco2mjhU
	 UgOoU0b52TUTZOkNt8BgUr0KKaNUHqynLI8MMUfsgVqDO8tXMtTISb9HGHrCkdXpl/jOB
	 61jf+JBvKQ0T+CXbYwhnovAvdDBVHSGxQZnTBoVOi0FUMnnc0/34aSW7Qv4NgUaAlTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mpiricsoftware.com;
	spf=pass smtp.mailfrom=mpiricsoftware.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.120
Received: from sender5-pp-g120.zoho.com (sender5-pp-g120.zoho.com [165.173.182.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C4C606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 06:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C4C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mpiricsoftware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mpiricsoftware.com
ARC-Seal: i=1; a=rsa-sha256; t=1798783296; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=GxAfJ5AMH+GLvWKWFtBjPrkbk8KfGDys9KJ/Sbybq6+lYxBbusjOYBfo+qmpo2jk6bxobyuT3Umiul/2FhpCvVmokabXkgbkXHNZifjeXU7FTLxR/Z7sbHtod/8QOVeIGA9IDmtrp3ImkLHWoNKgybWdBGjdQ1kdM822G5heOv8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798783296; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=1oZ6fh9uVx98pyRclblJrQDQW9F2lT98XB9JnxYfGvE=; 
	b=eLhrcYpUgAmvS/9hOeTRA8pfzq3MTMAlOCaCJVz07hJNu1DOIS7YIpV9E7QSZNSY/Y3wC96WZldbIFbIYNhxN63F6Ew0K+9LZBXkHsRvFRjcDuF+ryhnOYrCTydB6AqFmowHnah7/92QNpXatmAQmAs5u9u/tUVEhjHd58TxQXw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=mpiricsoftware.com;
	spf=pass  smtp.mailfrom=kalpan.jani@mpiricsoftware.com;
	dmarc=pass header.from=<kalpan.jani@mpiricsoftware.com>
DKIM-Signature: a=rsa-sha256; b=NGdOXAs1gJzkvCiZ96IFW6gR9h/b9bDzt7dX04m0HybbVIu0YPwu42/Fkcs+fbKHVPTSYZ0bDXB1jto26RUT3By0oa/dxZh0C1sDNeJr3rJXYQDtssDTjS5lqM9KAtTcSLaDdzZoeUCeCsaGKMDQlPZOKAH9IC4X9W7522KY9/M=; c=relaxed/relaxed; s=mpiric; d=mpiricsoftware.com; v=1; bh=1oZ6fh9uVx98pyRclblJrQDQW9F2lT98XB9JnxYfGvE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798783294949118.73429308937932;
	Thu, 31 Dec 2026 22:01:34 -0800 (PST)
From: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
To: mptcp@lists.linux.dev
Cc: shardul.b@mpiricsoftware.com,
	janak@mpiric.us,
	kalpanjani009@gmail.com,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>
Subject: [PATCH mptcp-next v11 1/2] mptcp: sched: add subflow avoid flag for BPF schedulers
Date: Fri,  1 Jan 2027 11:31:04 +0530
Message-ID: <20270101060105.465640-2-kalpan.jani@mpiricsoftware.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101060105.465640-1-kalpan.jani@mpiricsoftware.com>
References: <20270101060105.465640-1-kalpan.jani@mpiricsoftware.com>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

Allow BPF packet schedulers to mark MPTCP subflows as avoided.

Expose the avoid state through MPTCP diagnostics and provide a
kfunc for BPF schedulers to update the state.

Leave the avoid policy to BPF schedulers. They can inspect the
avoid flag when selecting subflows, without requiring core-side
filtering or fallback logic.

Signed-off-by: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
---
 include/uapi/linux/mptcp.h |  1 +
 net/mptcp/bpf.c            |  1 +
 net/mptcp/diag.c           |  2 ++
 net/mptcp/protocol.h       |  3 +++
 net/mptcp/sched.c          | 48 +++++++++++++++++++++++++++++++-------
 5 files changed, 46 insertions(+), 9 deletions(-)

diff --git a/include/uapi/linux/mptcp.h b/include/uapi/linux/mptcp.h
index 72a5d030154e1..b4ca97e074453 100644
--- a/include/uapi/linux/mptcp.h
+++ b/include/uapi/linux/mptcp.h
@@ -22,6 +22,7 @@
 #define MPTCP_SUBFLOW_FLAG_FULLY_ESTABLISHED	_BITUL(6)
 #define MPTCP_SUBFLOW_FLAG_CONNECTED		_BITUL(7)
 #define MPTCP_SUBFLOW_FLAG_MAPVALID		_BITUL(8)
+#define MPTCP_SUBFLOW_FLAG_AVOID		_BITUL(9)
 
 #define MPTCP_PM_CMD_GRP_NAME	"mptcp_pm_cmds"
 #define MPTCP_PM_EV_GRP_NAME	"mptcp_pm_events"
diff --git a/net/mptcp/bpf.c b/net/mptcp/bpf.c
index 74648ca1e99b5..6fcd2bb5e6bdd 100644
--- a/net/mptcp/bpf.c
+++ b/net/mptcp/bpf.c
@@ -312,6 +312,7 @@ BTF_KFUNCS_START(bpf_mptcp_common_kfunc_ids)
 BTF_ID_FLAGS(func, bpf_mptcp_subflow_ctx, KF_RET_NULL)
 BTF_ID_FLAGS(func, bpf_mptcp_subflow_tcp_sock, KF_RET_NULL)
 BTF_ID_FLAGS(func, mptcp_subflow_set_scheduled)
+BTF_ID_FLAGS(func, mptcp_subflow_set_avoid)
 BTF_ID_FLAGS(func, mptcp_subflow_active)
 BTF_ID_FLAGS(func, mptcp_set_timeout)
 BTF_ID_FLAGS(func, mptcp_wnd_end)
diff --git a/net/mptcp/diag.c b/net/mptcp/diag.c
index 59b123215b4b1..e0c0cdd296fd1 100644
--- a/net/mptcp/diag.c
+++ b/net/mptcp/diag.c
@@ -55,6 +55,8 @@ static int subflow_get_info(struct sock *sk, struct sk_buff *skb, bool net_admin
 		flags |= MPTCP_SUBFLOW_FLAG_BKUP_LOC;
 	if (READ_ONCE(sf->fully_established))
 		flags |= MPTCP_SUBFLOW_FLAG_FULLY_ESTABLISHED;
+	if (READ_ONCE(sf->avoid))
+		flags |= MPTCP_SUBFLOW_FLAG_AVOID;
 	if (sf->conn_finished)
 		flags |= MPTCP_SUBFLOW_FLAG_CONNECTED;
 	if (sf->map_valid)
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 9b0abbc6ad4ce..07b5b495caff1 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -615,6 +615,7 @@ struct mptcp_subflow_context {
 		__unused : 7;
 	bool	data_avail;
 	bool	scheduled;
+	bool	avoid;		    /* pkt scheduler: skip subflow if possible */
 	bool	pm_listener;	    /* a listener managed by the kernel PM? */
 	bool	fully_established;  /* path validated */
 	bool	close_event_done;   /* has done the post-closed part,
@@ -902,6 +903,8 @@ int mptcp_init_sched(struct mptcp_sock *msk,
 void mptcp_release_sched(struct mptcp_sock *msk);
 void mptcp_subflow_set_scheduled(struct mptcp_subflow_context *subflow,
 				 bool scheduled);
+void mptcp_subflow_set_avoid(struct mptcp_subflow_context *subflow,
+			     bool avoid);
 struct sock *mptcp_subflow_get_send(struct mptcp_sock *msk);
 struct sock *mptcp_subflow_get_retrans(struct mptcp_sock *msk);
 int mptcp_sched_get_send(struct mptcp_sock *msk);
diff --git a/net/mptcp/sched.c b/net/mptcp/sched.c
index 1e59072d478c9..98ae6fb1fee22 100644
--- a/net/mptcp/sched.c
+++ b/net/mptcp/sched.c
@@ -165,18 +165,36 @@ void mptcp_subflow_set_scheduled(struct mptcp_subflow_context *subflow,
 	WRITE_ONCE(subflow->scheduled, scheduled);
 }
 
+__bpf_kfunc void mptcp_subflow_set_avoid(struct mptcp_subflow_context *subflow,
+					 bool avoid)
+{
+	WRITE_ONCE(subflow->avoid, avoid);
+}
+
+static void mptcp_sched_clear_scheduled(struct mptcp_sock *msk)
+{
+	struct mptcp_subflow_context *subflow;
+
+	mptcp_for_each_subflow(msk, subflow) {
+		if (READ_ONCE(subflow->scheduled))
+			mptcp_subflow_set_scheduled(subflow, false);
+	}
+}
+
 int mptcp_sched_get_send(struct mptcp_sock *msk)
 {
 	struct mptcp_subflow_context *subflow;
+	int err;
 
 	msk_owned_by_me(msk);
 
-	/* the following check is moved out of mptcp_subflow_get_send */
+	/* Fallback uses the first subflow as a plain TCP socket. */
 	if (__mptcp_check_fallback(msk)) {
 		if (msk->first &&
 		    __tcp_can_send(msk->first) &&
 		    sk_stream_memory_free(msk->first)) {
-			mptcp_subflow_set_scheduled(mptcp_subflow_ctx(msk->first), true);
+			mptcp_subflow_set_scheduled(
+				mptcp_subflow_ctx(msk->first), true);
 			return 0;
 		}
 		return -EINVAL;
@@ -188,17 +206,23 @@ int mptcp_sched_get_send(struct mptcp_sock *msk)
 	}
 
 	if (msk->sched == &mptcp_sched_default || !msk->sched)
-		return mptcp_sched_default_get_send(msk);
-	return msk->sched->get_send(msk);
+		err = mptcp_sched_default_get_send(msk);
+	else
+		err = msk->sched->get_send(msk);
+
+	if (err)
+		mptcp_sched_clear_scheduled(msk);
+
+	return err;
 }
 
 int mptcp_sched_get_retrans(struct mptcp_sock *msk)
 {
 	struct mptcp_subflow_context *subflow;
+	int err;
 
 	msk_owned_by_me(msk);
 
-	/* the following check is moved out of mptcp_subflow_get_retrans */
 	if (__mptcp_check_fallback(msk))
 		return -EINVAL;
 
@@ -208,8 +232,14 @@ int mptcp_sched_get_retrans(struct mptcp_sock *msk)
 	}
 
 	if (msk->sched == &mptcp_sched_default || !msk->sched)
-		return mptcp_sched_default_get_retrans(msk);
-	if (msk->sched->get_retrans)
-		return msk->sched->get_retrans(msk);
-	return msk->sched->get_send(msk);
+		err = mptcp_sched_default_get_retrans(msk);
+	else if (msk->sched->get_retrans)
+		err = msk->sched->get_retrans(msk);
+	else
+		err = msk->sched->get_send(msk);
+
+	if (err)
+		mptcp_sched_clear_scheduled(msk);
+
+	return err;
 }
-- 
2.43.0

