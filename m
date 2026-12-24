Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798101477;
	b=pKBs0UT1YcztTtElFaF8qFVrq6G7Z8Qe9dzmuvTPgjgxsEpGDiJfdOQ/zntJJz+xo4xv
	 azHAW3MWrmwoeJgsY6mCqRUSIhu7zB8a9XOXzu4M7u0ICskJoIVUl/Jw6XY+PG0xc4irv
	 nIC4cYgdB3akRz3RQ1FArHV7cJIACPAlBHVxertqfPTqWjA8C572aqwzNbxGkOiPlyBox
	 A/TSS8H31gWsNw/5qTnf+nuOGLBs9en4apq7VVDneAusMlX5TR+H/wZcvdHvS0PyMRwyS
	 jWRXsIYrn0ecc/iHV656bIXXvGXWkyEctonG62mW6oim70QixDOezPJ5xI5x8nlZ2nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101477;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=olsAU4j+vhZdn2IOC5VNQIzeQp32+1PEimFSLHLpfYo=;
	b=GidnyNeX8gHrLl085tMs+iQPkiVWCewsnBmpjYWo/iaX3fB4gHYqKzTTvaQD7AZE11Ci
	 5gzrgUz2nupR8pIUa8s06I1Y82y8LVi0gg7xjV0Epw6hPtZK4sDtNsEFPE0dkhYrpzZCv
	 dJI6cVwmVdCpQnMOzgWTXRk2bDrKGvI0ze+/blqLHJp59husMQDwCW05cvFRRRi9uDxFc
	 sUAjjS/j9j8NDDnYL1zmS+ZVRE6FaSdf6olFSS0ljrZF6usM0y4zpbw0h5VZFnq+yu7qj
	 5tM25CIkTWUl5/eaPPDI+ocR45NhIiKSbNKc/uYy+ik2LWcEfAarODhzwE/LBqyyEdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mpiricsoftware.com;
	spf=pass smtp.mailfrom=mpiricsoftware.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.109
Received: from sender6-pp-e109.zoho.com (sender6-pp-e109.zoho.com [165.173.180.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFC3606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 08:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mpiricsoftware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mpiricsoftware.com
ARC-Seal: i=1; a=rsa-sha256; t=1798101472; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=P6d4CpfP0hKz9XpP/a80aqwTcbgP/GyjcokZBDvi/5/p4H+Dum0iEQxeCM01ql98P+KKkNErITug8ioBilDyG3GAEnTRmKvUQCiZk1eVDFsxNnaJqi5E5GdI9mjQi0fBKO4r67xuvepkj180QOixlH9+yZa24kfV8pAaXr9szAU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798101472; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=olsAU4j+vhZdn2IOC5VNQIzeQp32+1PEimFSLHLpfYo=; 
	b=DFyxAkkHadfLl/aZjkOV+hJS9IovRs9iQYoxELPySrGFSYsEbSouLXNzNc4/LCp08rAGCBCAPQucvr9tECX0ko0doH2uwHNKqHlXf+tVXCrdx/dC9+hiQr24PYqhekkJZaLUAzXADWdlZvNyT3LaeoFP9cHQjywkSkW6f0PdK+0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=mpiricsoftware.com;
	spf=pass  smtp.mailfrom=kalpan.jani@mpiricsoftware.com;
	dmarc=pass header.from=<kalpan.jani@mpiricsoftware.com>
DKIM-Signature: a=rsa-sha256; b=QiN/ZcKktMpJKQynkg7IczNQ+dOJOfyjSK75yI7jZGrF87Lxs97fdJHXtmIbzBzyLMI0lcWK53XBwc4Lud0CReTzGh1pyiXEx8OZ0HaFh45kzoqFW8vfPuhljC/AbruFmVyiUjdzNeaNF8K1kHwemh35qNrS9l4b4evLt6oAPXY=; c=relaxed/relaxed; s=mpiric; d=mpiricsoftware.com; v=1; bh=olsAU4j+vhZdn2IOC5VNQIzeQp32+1PEimFSLHLpfYo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798101470156599.7459192211752;
	Thu, 24 Dec 2026 00:37:50 -0800 (PST)
From: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
To: mptcp@lists.linux.dev
Cc: shardul.b@mpiricsoftware.com,
	janak@mpiric.us,
	kalpanjani009@gmail.com,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>
Subject: [PATCH mptcp-next v10 1/2] mptcp: sched: add subflow avoid flag for BPF schedulers
Date: Thu, 24 Dec 2026 14:07:31 +0530
Message-ID: <20261224083732.3480622-2-kalpan.jani@mpiricsoftware.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224083732.3480622-1-kalpan.jani@mpiricsoftware.com>
References: <20261224083732.3480622-1-kalpan.jani@mpiricsoftware.com>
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

Prefer non-avoided subflows in the default send and retransmission
scheduling paths when available. Preserve fallback behaviour when
no alternative subflow is available.

Expose the avoid state through MPTCP diagnostics and provide a
kfunc for BPF schedulers to update the state.

Signed-off-by: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
---
 include/uapi/linux/mptcp.h |   1 +
 net/mptcp/bpf.c            |   1 +
 net/mptcp/diag.c           |   2 +
 net/mptcp/protocol.c       |  76 ++++++++++++++-------
 net/mptcp/protocol.h       |   3 +
 net/mptcp/sched.c          | 131 +++++++++++++++++++++++++++++++++----
 6 files changed, 176 insertions(+), 38 deletions(-)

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
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index abaacbfbf07ca..cb1dce3e8220a 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1692,26 +1692,30 @@ bool mptcp_subflow_active(struct mptcp_subflow_context *subflow)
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
 
@@ -1726,17 +1730,29 @@ struct sock *mptcp_subflow_get_send(struct mptcp_sock *msk)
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
@@ -1749,7 +1765,6 @@ struct sock *mptcp_subflow_get_send(struct mptcp_sock *msk)
 	 * the queued mem, which basically ensure the above. We just need
 	 * to check that subflow has a non empty cwin.
 	 */
-	ssk = send_info[SSK_MODE_ACTIVE].ssk;
 	if (!ssk || !sk_stream_memory_free(ssk))
 		return NULL;
 
@@ -2646,37 +2661,50 @@ static void mptcp_tout_timer(struct timer_list *t)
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
index 0c41ebb0e402a..633119c41185e 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -612,6 +612,7 @@ struct mptcp_subflow_context {
 		__unused : 7;
 	bool	data_avail;
 	bool	scheduled;
+	bool	avoid;		    /* pkt scheduler: skip subflow if possible */
 	bool	pm_listener;	    /* a listener managed by the kernel PM? */
 	bool	fully_established;  /* path validated */
 	bool	close_event_done;   /* has done the post-closed part,
@@ -942,6 +943,8 @@ static inline bool __mptcp_subflow_active(struct mptcp_subflow_context *subflow)
 
 void mptcp_subflow_set_active(struct mptcp_subflow_context *subflow);
 
+void mptcp_subflow_set_avoid(struct mptcp_subflow_context *subflow, u32 avoid);
+
 bool mptcp_subflow_active(struct mptcp_subflow_context *subflow);
 
 void mptcp_subflow_drop_ctx(struct sock *ssk);
diff --git a/net/mptcp/sched.c b/net/mptcp/sched.c
index 1e59072d478c9..bc991321dafd3 100644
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
+	return err;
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
+	return err;
 }
-- 
2.43.0

