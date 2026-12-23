Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.120
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798029353;
	b=22HUlbBtvv0xes9bHU8AmIKOn6a5qk8mKCbvEr+yxux2pTgpPyKKxGYNRRZEP22/UZnz
	 jjUWgqiwk1Z0TIpcYzozlZZkAbqta5UqMSr02qIA1YoY/kLiY7j4fbWoyyA3KWUdFfzCw
	 uMqWe8F9vsxBvOClm5LIicbsYny472f7NwSbw4hdETa2N/Gl3gvC9liyjBMJCK62q6gXr
	 M2ii8h0+Eav8WtEa35nCk9qQIybbczr1HSHfx91kpGANvM8R/zo33Pv1onnrpl0wutcjw
	 yn65NoM7Q0SHj1TC7Gdk/kGaYWLe3Vfp0JNlIEzRweLZO0bJlpDc9KcpYSaZa0CeqNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029353;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=Jkgb4xuVkJTYiZBA0cItWrYEcNlteEDFOqkr+Wti+3o=;
	b=CH9i6ggsSMEJqGN8zLNGiM9LOIc+H11c2LCWEinPW+HPLhLNxcQIzfVvINtr1l1ciT0U
	 XI/inWSX5UWXXs9CNPubDvhE72n4h9fQGDThkyEUOsVbwmd03C9lblEshz1/kvUsBPXEX
	 krF07uwp320FkQ8W/TSzy/Khwa1WXgpJKXmZ7DXhndz/iy+PFPQoLZne+Jd4VVLFa0DR0
	 t4IJloYlDUs+T1B1Lk3Ss+uaVOx8tTII3628P66rHiXQJ9COqEpXjzm2oYjJQbpDkfVZm
	 QW0eBP7vorf13l0fRO5/WWVSRH28bj7pG+Y+eKXU0uQm9AvktJtav0vkBILOkrr0Y/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mpiricsoftware.com;
	spf=pass smtp.mailfrom=mpiricsoftware.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.120
Received: from sender6-pp-g120.zoho.com (sender6-pp-g120.zoho.com [165.173.180.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49A4606A31F
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 12:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mpiricsoftware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mpiricsoftware.com
ARC-Seal: i=1; a=rsa-sha256; t=1798029343; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=cQDlMX21pmZsZEDc9GQtu48LbnGO3g+uGc68cUrS++u2cNGN5ISx6TtSSQ+goYksZSIKy9RxD+ZW785402yWv+w9TqjzRoaPIGf9HKsERqGRNx/7XJg7Ny7bWBXYiUb7qgmMMrkRDAD3FjUyNkzH6nzjAvhTN/f1/Xf7Y87dE0U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798029343; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Jkgb4xuVkJTYiZBA0cItWrYEcNlteEDFOqkr+Wti+3o=; 
	b=dNHHzllZWO6pvY+z5WmwAwmvQkAf6G9s3q1tv/0obTIh7UU06IpeDSN3ulSzUHdDVedvEnDcbzunOZj52nHduJxh/K8eqtdM7Kj+7h9Di5XBNgzhtDX/4R+9d+GcriGqx0bswC5oxy0gQp3nos8qfjqD4WKqZIX/LbgKfZ9PmRM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=mpiricsoftware.com;
	spf=pass  smtp.mailfrom=kalpan.jani@mpiricsoftware.com;
	dmarc=pass header.from=<kalpan.jani@mpiricsoftware.com>
DKIM-Signature: a=rsa-sha256; b=Rj60l7dnUK3OI1OP62/wPmCY8B7TT+eRYH8Gvbmt0UjdTX7DINE4+hJeXefmu+S7NTDdQUPxf18OuKyOj9Ooz8r22VRffWFmO+RRS9il+K2rhGj0G0ItdKqjoQN4JfEMrhq9mn3UVzUPlL9XdJiDjKs9YF1WnkKD3E0qU0Uk3K0=; c=relaxed/relaxed; s=mpiric; d=mpiricsoftware.com; v=1; bh=Jkgb4xuVkJTYiZBA0cItWrYEcNlteEDFOqkr+Wti+3o=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798029333131905.4072842981539;
	Wed, 23 Dec 2026 04:35:33 -0800 (PST)
From: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
To: mptcp@lists.linux.dev
Cc: shardul.b@mpiricsoftware.com,
	janak@mpiric.us,
	kalpanjani009@gmail.com,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>
Subject: [PATCH mptcp-next v9 1/2] mptcp: sched: add subflow avoid flag for BPF schedulers
Date: Wed, 23 Dec 2026 18:05:10 +0530
Message-ID: <20261223123511.2712192-2-kalpan.jani@mpiricsoftware.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223123511.2712192-1-kalpan.jani@mpiricsoftware.com>
References: <20261223123511.2712192-1-kalpan.jani@mpiricsoftware.com>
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

Add scheduler-controlled subflow avoidance to the MPTCP core.

BPF schedulers can mark subflows as avoided, allowing the core
to prefer non-avoided subflows during send and retransmission
selection while retaining fallback behaviour.

Signed-off-by: Kalpan Jani <kalpan.jani@mpiricsoftware.com>

 include/uapi/linux/mptcp.h |   1 +
 net/mptcp/bpf.c            |   1 +
 net/mptcp/diag.c           |   2 +
 net/mptcp/protocol.c       |  76 +++++++++++++++++---------
 net/mptcp/protocol.h       |   3 ++
 net/mptcp/sched.c          | 131 ++++++++++++++++++++++++++++++++++++++++-----
 6 files changed, 176 insertions(+), 38 deletions(-)
diff --git a/include/uapi/linux/mptcp.h b/include/uapi/linux/mptcp.h
index 72a5d030154e1ac5ffb7275553674b7e1c4e8734..b4ca97e074453da05d979db82e97fe9214319727 100644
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
index 74648ca1e99b559468c06d2e83bc72059928818e..6fcd2bb5e6bddb14056fa72da554aed23122c846 100644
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
index 70cf9ebce8338bde3b0bb10fc8620905b15f5190..7a2c40a63dfa4d85f6d00e6d158fc6c57eabd6e9 100644
--- a/net/mptcp/diag.c
+++ b/net/mptcp/diag.c
@@ -49,6 +49,8 @@ static int subflow_get_info(struct sock *sk, struct sk_buff *skb, bool net_admin
 		flags |= MPTCP_SUBFLOW_FLAG_BKUP_LOC;
 	if (READ_ONCE(sf->fully_established))
 		flags |= MPTCP_SUBFLOW_FLAG_FULLY_ESTABLISHED;
+	if (READ_ONCE(sf->avoid))
+		flags |= MPTCP_SUBFLOW_FLAG_AVOID;
 	if (sf->conn_finished)
 		flags |= MPTCP_SUBFLOW_FLAG_CONNECTED;
 	if (sf->map_valid)
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index be23768b6d051228de2a5ab7dfdb972ef6379062..cd1d5dc8a2057aca2f41c1d8b88f5f9000bb2540 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1630,26 +1630,30 @@ bool mptcp_subflow_active(struct mptcp_subflow_context *subflow)
  */
 struct sock *mptcp_subflow_get_send(struct mptcp_sock *msk)
 {
-	struct subflow_send_info send_info[SSK_MODE_MAX];
+	struct subflow_send_info send_info[SSK_MODE_MAX][2];
 	struct mptcp_subflow_context *subflow;
 	struct sock *sk = (struct sock *)msk;
 	u32 pace, burst, wmem;
-	int i, nr_active = 0;
+	int i, j, nr_active = 0;
 	struct sock *ssk;
 	u64 linger_time;
 	long tout = 0;
 
-	/* pick the subflow with the lower wmem/wspace ratio */
+	/* Pick the subflow with the lower wmem/wspace ratio. */
 	for (i = 0; i < SSK_MODE_MAX; ++i) {
-		send_info[i].ssk = NULL;
-		send_info[i].linger_time = -1;
+		for (j = 0; j < 2; ++j) {
+			send_info[i][j].ssk = NULL;
+			send_info[i][j].linger_time = -1;
+		}
 	}
 
 	mptcp_for_each_subflow(msk, subflow) {
 		bool backup = subflow->backup || subflow->request_bkup;
+		bool avoid = READ_ONCE(subflow->avoid);
+		int mode = backup ? SSK_MODE_BACKUP : SSK_MODE_ACTIVE;
 
 		trace_mptcp_subflow_get_send(subflow);
-		ssk =  mptcp_subflow_tcp_sock(subflow);
+		ssk = mptcp_subflow_tcp_sock(subflow);
 		if (!mptcp_subflow_active(subflow))
 			continue;
 
@@ -1664,17 +1668,29 @@ struct sock *mptcp_subflow_get_send(struct mptcp_sock *msk)
 				continue;
 		}
 
-		linger_time = div_u64((u64)READ_ONCE(ssk->sk_wmem_queued) << 32, pace);
-		if (linger_time < send_info[backup].linger_time) {
-			send_info[backup].ssk = ssk;
-			send_info[backup].linger_time = linger_time;
+		linger_time = div_u64((u64)READ_ONCE(ssk->sk_wmem_queued) << 32,
+				      pace);
+		if (linger_time < send_info[mode][avoid].linger_time) {
+			send_info[mode][avoid].ssk = ssk;
+			send_info[mode][avoid].linger_time = linger_time;
 		}
 	}
 	__mptcp_set_timeout(sk, tout);
 
-	/* pick the best backup if no other subflow is active */
-	if (!nr_active)
-		send_info[SSK_MODE_ACTIVE].ssk = send_info[SSK_MODE_BACKUP].ssk;
+	/* Use backup subflows only if no non-backup subflow is active. */
+	if (!nr_active) {
+		for (j = 0; j < 2; ++j)
+			send_info[SSK_MODE_ACTIVE][j] =
+				send_info[SSK_MODE_BACKUP][j];
+	}
+
+	/*
+	 * Prefer non-avoided subflows within the selected active/backup
+	 * class. Use avoided subflows only when no preferred candidate exists.
+	 */
+	ssk = send_info[SSK_MODE_ACTIVE][0].ssk;
+	if (!ssk)
+		ssk = send_info[SSK_MODE_ACTIVE][1].ssk;
 
 	/* According to the blest algorithm, to avoid HoL blocking for the
 	 * faster flow, we need to:
@@ -1687,7 +1703,6 @@ struct sock *mptcp_subflow_get_send(struct mptcp_sock *msk)
 	 * the queued mem, which basically ensure the above. We just need
 	 * to check that subflow has a non empty cwin.
 	 */
-	ssk = send_info[SSK_MODE_ACTIVE].ssk;
 	if (!ssk || !sk_stream_memory_free(ssk))
 		return NULL;
 
@@ -2568,37 +2583,50 @@ static void mptcp_tout_timer(struct timer_list *t)
  */
 struct sock *mptcp_subflow_get_retrans(struct mptcp_sock *msk)
 {
-	struct sock *backup = NULL, *pick = NULL;
+	struct sock *backup[2] = {};
+	struct sock *pick[2] = {};
 	struct mptcp_subflow_context *subflow;
 	int min_stale_count = INT_MAX;
 
 	mptcp_for_each_subflow(msk, subflow) {
 		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
+		bool avoid = READ_ONCE(subflow->avoid);
 
 		if (!__mptcp_subflow_active(subflow))
 			continue;
 
 		/* still data outstanding at TCP level? skip this */
 		if (!tcp_rtx_and_write_queues_empty(ssk)) {
-			min_stale_count = min_t(int, min_stale_count, subflow->stale_count);
+			min_stale_count = min_t(int, min_stale_count,
+						subflow->stale_count);
 			continue;
 		}
 
 		if (subflow->backup || subflow->request_bkup) {
-			if (!backup)
-				backup = ssk;
+			if (!backup[avoid])
+				backup[avoid] = ssk;
 			continue;
 		}
 
-		if (!pick)
-			pick = ssk;
+		if (!pick[avoid])
+			pick[avoid] = ssk;
 	}
 
-	if (pick)
-		return pick;
+	/* Prefer non-avoided non-backup subflows. */
+	if (pick[0])
+		return pick[0];
+	if (pick[1])
+		return pick[1];
+
+	/* Use backup only if there are no progresses anywhere. */
+	if (min_stale_count > 1) {
+		if (backup[0])
+			return backup[0];
+		if (backup[1])
+			return backup[1];
+	}
 
-	/* use backup only if there are no progresses anywhere */
-	return min_stale_count > 1 ? backup : NULL;
+	return NULL;
 }
 
 bool __mptcp_retransmit_pending_data(struct sock *sk)
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 9febcaf84762d465e0a6ea36f0f49e8e7f603e96..91da691e05bb5d3ccda9b9c8a8864138accf27cd 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -607,6 +607,7 @@ struct mptcp_subflow_context {
 		__unused : 9;
 	bool	data_avail;
 	bool	scheduled;
+	bool	avoid;		    /* pkt scheduler: skip subflow if possible */
 	bool	pm_listener;	    /* a listener managed by the kernel PM? */
 	bool	fully_established;  /* path validated */
 	bool	close_event_done;   /* has done the post-closed part,
@@ -935,6 +936,8 @@ static inline bool __mptcp_subflow_active(struct mptcp_subflow_context *subflow)
 
 void mptcp_subflow_set_active(struct mptcp_subflow_context *subflow);
 
+void mptcp_subflow_set_avoid(struct mptcp_subflow_context *subflow, u32 avoid);
+
 bool mptcp_subflow_active(struct mptcp_subflow_context *subflow);
 
 void mptcp_subflow_drop_ctx(struct sock *ssk);
diff --git a/net/mptcp/sched.c b/net/mptcp/sched.c
index 1e59072d478c9b52c7f7b60431b589f6ca3abe65..8caa8e547337fc9b5f0e229138e24c386018fd34 100644
--- a/net/mptcp/sched.c
+++ b/net/mptcp/sched.c
@@ -165,13 +165,68 @@ void mptcp_subflow_set_scheduled(struct mptcp_subflow_context *subflow,
 	WRITE_ONCE(subflow->scheduled, scheduled);
 }
 
-int mptcp_sched_get_send(struct mptcp_sock *msk)
+__bpf_kfunc void mptcp_subflow_set_avoid(struct mptcp_subflow_context *subflow,
+					 u32 avoid)
+{
+	WRITE_ONCE(subflow->avoid, !!avoid);
+}
+
+enum mptcp_sched_subflow_state {
+	MPTCP_SCHED_SUBFLOW_NONE,
+	MPTCP_SCHED_SUBFLOW_AVOIDED_ONLY,
+	MPTCP_SCHED_SUBFLOW_ELIGIBLE,
+};
+
+static enum mptcp_sched_subflow_state
+mptcp_sched_get_subflow_state(struct mptcp_sock *msk)
 {
 	struct mptcp_subflow_context *subflow;
+	bool avoided = false;
+	bool eligible = false;
+
+	mptcp_for_each_subflow(msk, subflow) {
+		if (!READ_ONCE(subflow->scheduled))
+			continue;
+
+		if (READ_ONCE(subflow->avoid))
+			avoided = true;
+		else
+			eligible = true;
+	}
+
+	if (eligible && avoided) {
+		mptcp_for_each_subflow(msk, subflow) {
+			if (READ_ONCE(subflow->scheduled) &&
+			    READ_ONCE(subflow->avoid))
+				mptcp_subflow_set_scheduled(subflow, false);
+		}
+	}
+
+	if (eligible)
+		return MPTCP_SCHED_SUBFLOW_ELIGIBLE;
+
+	return avoided ? MPTCP_SCHED_SUBFLOW_AVOIDED_ONLY :
+		MPTCP_SCHED_SUBFLOW_NONE;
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
+int mptcp_sched_get_send(struct mptcp_sock *msk)
+{
+	enum mptcp_sched_subflow_state state;
+	int err;
 
 	msk_owned_by_me(msk);
 
-	/* the following check is moved out of mptcp_subflow_get_send */
+	/* Fallback uses the first subflow as a plain TCP socket. */
 	if (__mptcp_check_fallback(msk)) {
 		if (msk->first &&
 		    __tcp_can_send(msk->first) &&
@@ -182,34 +237,82 @@ int mptcp_sched_get_send(struct mptcp_sock *msk)
 		return -EINVAL;
 	}
 
-	mptcp_for_each_subflow(msk, subflow) {
-		if (READ_ONCE(subflow->scheduled))
-			return 0;
+	state = mptcp_sched_get_subflow_state(msk);
+	if (state == MPTCP_SCHED_SUBFLOW_ELIGIBLE)
+		return 0;
+
+	if (state == MPTCP_SCHED_SUBFLOW_AVOIDED_ONLY) {
+		mptcp_sched_clear_scheduled(msk);
+		return mptcp_sched_default_get_send(msk);
 	}
 
 	if (msk->sched == &mptcp_sched_default || !msk->sched)
+		err = mptcp_sched_default_get_send(msk);
+	else
+		err = msk->sched->get_send(msk);
+
+	state = mptcp_sched_get_subflow_state(msk);
+	if (state == MPTCP_SCHED_SUBFLOW_ELIGIBLE)
+		return 0;
+
+	if (state == MPTCP_SCHED_SUBFLOW_AVOIDED_ONLY) {
+		if (err) {
+			mptcp_sched_clear_scheduled(msk);
+			return err;
+		}
+
+		if (msk->sched == &mptcp_sched_default || !msk->sched)
+			return 0;
+
+		mptcp_sched_clear_scheduled(msk);
 		return mptcp_sched_default_get_send(msk);
-	return msk->sched->get_send(msk);
+	}
+
+	return err ?: -EINVAL;
 }
 
 int mptcp_sched_get_retrans(struct mptcp_sock *msk)
 {
-	struct mptcp_subflow_context *subflow;
+	enum mptcp_sched_subflow_state state;
+	int err;
 
 	msk_owned_by_me(msk);
 
-	/* the following check is moved out of mptcp_subflow_get_retrans */
 	if (__mptcp_check_fallback(msk))
 		return -EINVAL;
 
-	mptcp_for_each_subflow(msk, subflow) {
-		if (READ_ONCE(subflow->scheduled))
-			return 0;
+	state = mptcp_sched_get_subflow_state(msk);
+	if (state == MPTCP_SCHED_SUBFLOW_ELIGIBLE)
+		return 0;
+
+	if (state == MPTCP_SCHED_SUBFLOW_AVOIDED_ONLY) {
+		mptcp_sched_clear_scheduled(msk);
+		return mptcp_sched_default_get_retrans(msk);
 	}
 
 	if (msk->sched == &mptcp_sched_default || !msk->sched)
+		err = mptcp_sched_default_get_retrans(msk);
+	else if (msk->sched->get_retrans)
+		err = msk->sched->get_retrans(msk);
+	else
+		err = msk->sched->get_send(msk);
+
+	state = mptcp_sched_get_subflow_state(msk);
+	if (state == MPTCP_SCHED_SUBFLOW_ELIGIBLE)
+		return 0;
+
+	if (state == MPTCP_SCHED_SUBFLOW_AVOIDED_ONLY) {
+		if (err) {
+			mptcp_sched_clear_scheduled(msk);
+			return err;
+		}
+
+		if (msk->sched == &mptcp_sched_default || !msk->sched)
+			return 0;
+
+		mptcp_sched_clear_scheduled(msk);
 		return mptcp_sched_default_get_retrans(msk);
-	if (msk->sched->get_retrans)
-		return msk->sched->get_retrans(msk);
-	return msk->sched->get_send(msk);
+	}
+
+	return err ?: -EINVAL;
 }
