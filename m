Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309644;
	b=YpcApjj0SvGfEtqAisniRmFl55u1tJsi9Es7iGAgHfoVu1Kjyf3F+/3qYF3gJXB9KLQN
	 v68xkDfUVBrgFadO9T6Njmquv2zGhF9tJBgNcC8Yuzb4keHvI1UMN51M2s3RIfukZZ0H7
	 ESV0ZQ3A0PngDdM6OANVQJhJbCV69K3W9bYhb7K7Z50/F0OelJNCCQAGQmJj4ttxCymGV
	 kitnN+S4lDTg+MteqSeBbzfxmFPq1mpvY3nirmpdSQvq4ujaaIkmN+q5brWz8UWHwpFtv
	 6iLT2jar1+7j4XA+BO4unxlVRVx7eIxdn6wir0Q4NbLhk3bFG+oFospQUMq92A/aDJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=76JAfDNorrgPz/Px1Cs1X5kTxjXItGxJWXkBk3ZMk6E=;
	b=VqEl6cw9pHxx2Qf+2z7fSOAVjA/N1rIn7EMOomtiRHvtOGXocp8BEe0IOnTxwHeisgDm
	 UMG8dHGNUUDTR/7hrb2XNx+Ha/Nm5lWBYFs9PPfTY+9Kpp7689bpL+TJoPScAJFGEelo6
	 BOIHc971Ng8rDy6S0xUTItBvbMOFsikEDcHyIFhGbFZeSAvQzrIWH+56A1O5RN5iPgu2+
	 RizWd6VhrvlySdBVl0x88VNTRZbplHjDautwxjtkN+L0IHlKmChNY+yJtG7Bhtqp6YGtJ
	 d/vsQgLaWQGMmMUqthil0BKhE/JREPBtkdCK4aS5+rPYxAZaIrb+92nytpFqAwe+a5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SEOw6MCX;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA9D606A32C
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 14:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA9D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SEOw6MCX
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so3945390a12.2
        for <mptcp@lists.linux.dev>; Thu, 03 Dec 2026 06:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309643; x=1796914443; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=76JAfDNorrgPz/Px1Cs1X5kTxjXItGxJWXkBk3ZMk6E=;
        b=SEOw6MCXpmpWIdF1JjzK706WaLaWRJja+WruDTM6nAn00AlnneoO5JepKqmO4GqyTh
         qxvfkHZIjCIr2tRQzi5vdqLd4xyMG42Pfecwg5tXbij2Nqg7GSxkj3zpijEJmTib5Fe6
         qv0f/d5RveeJ9oAfz1snlmwVpyjtOhzRAbIvbdNUpMoQYiFaqlHNmiLNHWxd1hLhc7iy
         d3hJ7wNGp5VSgNfeJNd4vdN2cQlTsO2MVFrT0SSxVJS7sWTWuG6Y+n/93FmfhK/HXtgQ
         INo0652mij/HHtR0vK+VziqRWn+g2SsHdcB/5sUTHRcjvB/D/I5R+xtr1OrMP2lFhytH
         GJEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309643; x=1796914443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=76JAfDNorrgPz/Px1Cs1X5kTxjXItGxJWXkBk3ZMk6E=;
        b=LCGPM63zyKoohmu4SVyxH7rS/oVUUdjXfD1BVp11vxB4KJR421f6vmhaVnHOIHWn1n
         UPDqMRgRPRi4QsMku7jc8kLtY72PKrH9Z3/zwsRSN1BZGOjTh63gjCfBW/3aYJWURIm9
         LLARioXOYIoFNJ0tolwRrC77JzWb7ugtfOzKesGYEspYb/sqefYu5SMSwQ+OYmoALXhv
         as+hbUPjOUUDZSoyfcr7Y1JMhS2l+FHUIbHBezPUd5SogBn3iesER9EpKpZjgsolFuQI
         wyadaBGWPsDDox7rmU1uF+eu9/S5PpPFVOHfiJQgMvtfmpJkcvXRHhZ62mrObvV78se1
         JZRA==
X-Gm-Message-State: APuU4Z8MpHonVkIFD4jXKiBPabN4jpjzEz50lYtlv2e5oAWLjpSux+Z0
	jbkmogjCeyTlPszt3jgnntBIRgLfODoP/0ScJ3QnD4IcgHlhMInCk4ELPbwp9RYeKmY=
X-Gm-Gg: AZFdTZe4HMBy1xC8J2CvsLCG1Ffm8CxYXqiMOiPIx7wbZtrLEvGvcjOz5xeGjyxoRPL
	ICvobDgt7Xmv40itcGHCX4Ec1QGonzHR+lQy4o2wSEN/1zjEyJf0NZO55lsx7OEFfECkz73NVgh
	6BRoypbSpyhcqGb51ur9paHXPJ4MmI8Yf7ILmA7zhDfgmu3JL0UvIerRYkR2LCvqFxV2I2ixw3a
	Dd/sHnxof+PnYV5cP+KlfPqf+D1hI9BAeAJ1LRBxKKGu/vvOgFDVWa37cH7YA1Zb+o1eXG3QwxQ
	6TT+nl2QDfvMVNvi8AJxt3y/xyEJxdwkedp+D6Vm9zXDpOy/TZikXl55t7/UjHILupSWE7csfJM
	f7YXeoYRZbC+DXeACbuzZIPA7aGDTl7+k0axnbpmMC10ObkeIAtsrnO5ZSJLQ0q3mExjo6+gqP7
	kbS7Slgn3Q5PlpBBaFhVZ1RV8vLZ2UEDaAsynFNIoL1qdn2J0MWaVURKjcnU1dl2BitDeGCXmVS
	F0LIVIoEjBAhSrmcZHwBPRY27THcvxFSy5W/Z/sz+z29hHzW0s03SHZwERTeP8lcvEb6TRh4bbk
	HJDKpi7juMpxmzXr7wdq4HlxKe3hmmZO1pBWEPRYuSwbfRBm9dkvxP/sbX4693QuRPrgEoNZe3I
	OEHkJnYqONqBWcoOIcHtF/5C3yN6ID3LqugnafGo=
X-Received: by 2002:a17:902:f609:b0:2ef:d46a:aa2b with SMTP id d9443c01a7336-2f03f215985mr382885305ad.38.1796309642476;
        Thu, 03 Dec 2026 06:54:02 -0800 (PST)
Received: from zibuyu-fedora ([38.255.17.51])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f162738c93sm51299715ad.43.2026.12.03.06.54.00
        for <mptcp@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:54:02 -0800 (PST)
From: Ruilin Mao <zibuyu423@gmail.com>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next 1/2] mptcp: support a connection-wide SO_MAX_PACING_RATE
Date: Thu,  3 Dec 2026 22:53:20 +0800
Message-ID: <179630953225.20.6842896706912408920.mptcp-578-0001@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179630953225.20.4977913523988952504.mptcp-578-0000@gmail.com>
References: <179630953225.20.4977913523988952504.mptcp-578-0000@gmail.com>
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

Allow an application to cap the aggregate transmit rate of a Multipath
TCP connection. Applying the same rate independently to every subflow
would let throughput grow with the number of paths and a fixed division
would waste bandwidth when a path is idle.

Charge successful TCP payload transmissions, including retransmissions,
to a common departure clock. A subflow waits until both its congestion
control and the shared clock allow it to send. This also works with fq,
which otherwise sees each TCP subflow as an independent flow. Allow a
bounded amount of credit to account for coarse timer resolution.

Keep the normal SOL_SOCKET handling of 32-bit and native-width values.
New subflows share their connection's clock, and a child handed off to
plain TCP inherits the native TCP limit. Recheck outstanding timers
when the application raises or removes a limit.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/578
Signed-off-by: Ruilin Mao <zibuyu423@gmail.com>
---
 include/linux/tcp.h   |  1 +
 include/net/mptcp.h   | 14 +++++++++++++
 net/ipv4/tcp_output.c | 12 +++++++----
 net/mptcp/protocol.c  | 40 ++++++++++++++++++++++++++++++++++++
 net/mptcp/protocol.h  |  9 +++++++++
 net/mptcp/sockopt.c   | 47 ++++++++++++++++++++++++++++++++++++++++++-
 net/mptcp/subflow.c   |  9 +++++++++
 7 files changed, 127 insertions(+), 5 deletions(-)

diff --git a/include/linux/tcp.h b/include/linux/tcp.h
index d4b07fbae2d5..b35cdbe0e1dd 100644
--- a/include/linux/tcp.h
+++ b/include/linux/tcp.h
@@ -515,6 +515,7 @@ struct tcp_sock {
 	u32     plb_rehash;     /* PLB-triggered rehash attempts */
 #if IS_ENABLED(CONFIG_MPTCP)
 	bool	is_mptcp;
+	bool	mptcp_pacing;
 #endif
 #if IS_ENABLED(CONFIG_AF_KCM)
 	bool	kcm_attached;
diff --git a/include/net/mptcp.h b/include/net/mptcp.h
index 8943d9f2b48b8ff0af2ec19a322bc29949af3abf..e8cced86b6152101b151f58d80474ade8ffc25d5 100644
--- a/include/net/mptcp.h
+++ b/include/net/mptcp.h
@@ -140,6 +140,11 @@ static inline bool sk_is_mptcp(const struct sock *sk)
 	return tcp_sk(sk)->is_mptcp;
 }
 
+static inline bool mptcp_needs_pacing(const struct sock *sk)
+{
+	return tcp_sk(sk)->mptcp_pacing;
+}
+
 static inline bool rsk_is_mptcp(const struct request_sock *req)
 {
 	return tcp_rsk(req)->is_mptcp;
@@ -157,6 +162,8 @@ static inline bool msk_is_mptcp(const struct sock *sk)
 	       sk->sk_protocol == IPPROTO_MPTCP;
 }
 
+u64 mptcp_pacing_deadline(const struct sock *ssk);
+void mptcp_pacing_account(const struct sock *ssk, unsigned int len);
 void mptcp_space(const struct sock *ssk, int *space, int *full_space);
 bool mptcp_syn_options(struct sock *sk, const struct sk_buff *skb,
 		       unsigned int *size, struct mptcp_out_options *opts);
@@ -258,6 +265,11 @@ static inline bool sk_is_mptcp(const struct sock *sk)
 	return false;
 }
 
+static inline bool mptcp_needs_pacing(const struct sock *sk)
+{
+	return false;
+}
+
 static inline bool rsk_is_mptcp(const struct request_sock *req)
 {
 	return false;
@@ -309,6 +321,8 @@ static inline bool mptcp_skb_can_collapse(const struct sk_buff *to,
 	return true;
 }
 
+static inline u64 mptcp_pacing_deadline(const struct sock *ssk) { return 0; }
+static inline void mptcp_pacing_account(const struct sock *ssk, unsigned int len) { }
 static inline void mptcp_space(const struct sock *ssk, int *s, int *fs) { }
 static inline void mptcp_seq_show(struct seq_file *seq) { }
 
diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index cf3ddc055d48..99f72fceb16a 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -1520,6 +1520,8 @@ static void tcp_update_skb_after_send(struct sock *sk, struct sk_buff *skb,
 			tp->tcp_wstamp_ns += len_ns;
 		}
 	}
+	if (mptcp_needs_pacing(sk))
+		mptcp_pacing_account(sk, skb->len);
 	list_move_tail(&skb->tcp_tsorted_anchor, &tp->tsorted_sent_queue);
 }
 
@@ -2879,16 +2881,18 @@ static int tcp_mtu_probe(struct sock *sk)
 static bool tcp_pacing_check(struct sock *sk)
 {
 	struct tcp_sock *tp = tcp_sk(sk);
+	u64 deadline = tcp_needs_internal_pacing(sk) ? tp->tcp_wstamp_ns : 0;
 
-	if (!tcp_needs_internal_pacing(sk))
-		return false;
+	/* fq can pace a TCP flow but cannot see the other subflows. */
+	if (mptcp_needs_pacing(sk))
+		deadline = max(deadline, mptcp_pacing_deadline(sk));
 
-	if (tp->tcp_wstamp_ns <= tp->tcp_clock_cache)
+	if (deadline <= tp->tcp_clock_cache)
 		return false;
 
 	if (!hrtimer_is_queued(&tp->pacing_timer)) {
 		hrtimer_start(&tp->pacing_timer,
-			      ns_to_ktime(tp->tcp_wstamp_ns),
+			      ns_to_ktime(deadline),
 			      HRTIMER_MODE_ABS_PINNED_SOFT);
 		sock_hold(sk);
 	}
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index bba84018cb67..62faf4258877 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1576,6 +1576,42 @@ bool mptcp_subflow_active(struct mptcp_subflow_context *subflow)
 #define SSK_MODE_BACKUP	1
 #define SSK_MODE_MAX	2
 
+u64 mptcp_pacing_deadline(const struct sock *ssk)
+{
+	const struct sock *sk = mptcp_subflow_ctx(ssk)->conn;
+
+	return sk ? atomic64_read(&mptcp_sk(sk)->pacing_next_ns) : 0;
+}
+
+void mptcp_pacing_account(const struct sock *ssk, unsigned int len)
+{
+	struct sock *sk = mptcp_subflow_ctx(ssk)->conn;
+	s64 now, next, interval, credit;
+	struct mptcp_sock *msk;
+	unsigned long rate;
+
+	if (!sk || !len)
+		return;
+
+	msk = mptcp_sk(sk);
+	spin_lock_bh(&msk->pacing_lock);
+	rate = READ_ONCE(sk->sk_max_pacing_rate);
+	if (rate && rate != ~0UL) {
+		/* Keep enough credit for one timer tick. Without GSO a tick can
+		 * cover several packets, all of which should be sent on wakeup.
+		 * Limit idle credit to one MPTCP burst on fast connections.
+		 */
+		now = tcp_sk(ssk)->tcp_clock_cache;
+		interval = div64_ul((u64)len * NSEC_PER_SEC, rate);
+		credit = min_t(s64, hrtimer_resolution,
+			       div64_ul((u64)MPTCP_SEND_BURST_SIZE * NSEC_PER_SEC, rate));
+		credit = max(credit, interval / 2);
+		next = max_t(s64, atomic64_read(&msk->pacing_next_ns), now - credit);
+		atomic64_set(&msk->pacing_next_ns, next + interval);
+	}
+	spin_unlock_bh(&msk->pacing_lock);
+}
+
 /* implement the mptcp packet scheduler;
  * returns the subflow that will transmit the next DSS
  * additionally updates the rtx timeout
@@ -3179,6 +3215,8 @@ static void __mptcp_init_sock(struct sock *sk)
 	INIT_WORK(&msk->work, mptcp_worker);
 	msk->out_of_order_queue = RB_ROOT;
 	msk->first_pending = NULL;
+	spin_lock_init(&msk->pacing_lock);
+	atomic64_set(&msk->pacing_next_ns, 0);
 
 	/* msk does not go through tcp_init_sock(); seed RTO bounds. */
 	icsk->icsk_rto_min =
@@ -3637,6 +3675,7 @@ static int mptcp_disconnect(struct sock *sk, int flags)
 	WRITE_ONCE(msk->csum_enabled, mptcp_is_checksum_enabled(sock_net(sk)));
 	mptcp_pm_data_reset(msk);
 	mptcp_ca_reset(sk);
+	atomic64_set(&msk->pacing_next_ns, 0);
 	msk->bytes_consumed = 0;
 	msk->bytes_acked = 0;
 	msk->bytes_received = 0;
@@ -3761,6 +3800,7 @@ struct sock *mptcp_sk_clone_init(const struct sock *sk,
 	WRITE_ONCE(msk->snd_una, msk->write_seq);
 	WRITE_ONCE(msk->wnd_end, msk->snd_nxt + tcp_sk(ssk)->snd_wnd);
 	msk->setsockopt_seq = mptcp_sk(sk)->setsockopt_seq;
+	tcp_sk(ssk)->mptcp_pacing = mptcp_pacing_enabled(nsk);
 	mptcp_init_sched(msk, mptcp_sk(sk)->sched);
 
 	/* passive msk is created after the first/MPC subflow */
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 7d226ee38315..ff78c6a52323 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -307,6 +307,8 @@ struct mptcp_sock {
 	u64		bytes_received;
 	u64		ack_seq;
 	atomic64_t	rcv_wnd_sent;
+	atomic64_t	pacing_next_ns;
+	spinlock_t	pacing_lock;	/* serializes charging and rate changes */
 	u64		rcv_data_fin_seq;
 	u64		bytes_retrans;
 	u64		bytes_consumed;
@@ -1291,6 +1293,13 @@ static inline bool mptcp_pm_add_addr_c_flag_case(struct mptcp_sock *msk)
 	       msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk);
 }
 
+static inline bool mptcp_pacing_enabled(const struct sock *sk)
+{
+	unsigned long rate = READ_ONCE(sk->sk_max_pacing_rate);
+
+	return rate && rate != ~0UL;
+}
+
 void mptcp_sockopt_sync_locked(struct mptcp_sock *msk, struct sock *ssk);
 
 static inline struct mptcp_ext *mptcp_get_ext(const struct sk_buff *skb)
diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
index fcf6feb2a9eb..96adce1b79eb 100644
--- a/net/mptcp/sockopt.c
+++ b/net/mptcp/sockopt.c
@@ -297,6 +297,49 @@ static int mptcp_setsockopt_sol_socket_linger(struct mptcp_sock *msk, sockptr_t
 	return 0;
 }
 
+static int mptcp_setsockopt_pacing_rate(struct mptcp_sock *msk, sockptr_t optval,
+					unsigned int optlen)
+{
+	struct mptcp_subflow_context *subflow;
+	struct sock *sk = (struct sock *)msk;
+	unsigned long old, rate;
+	bool relaxed;
+	int ret;
+
+	lock_sock(sk);
+	old = READ_ONCE(sk->sk_max_pacing_rate);
+	ret = sk_setsockopt(sk, SOL_SOCKET, SO_MAX_PACING_RATE, optval, optlen);
+	if (ret)
+		goto out;
+
+	rate = READ_ONCE(sk->sk_max_pacing_rate);
+	if (rate == old)
+		goto out;
+
+	relaxed = old && old != ~0UL && (!rate || rate > old);
+	if (relaxed) {
+		/* Account sends using the previous rate before clearing its debt. */
+		spin_lock_bh(&msk->pacing_lock);
+		atomic64_set(&msk->pacing_next_ns, 0);
+		spin_unlock_bh(&msk->pacing_lock);
+	}
+	mptcp_for_each_subflow(msk, subflow) {
+		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
+		struct hrtimer *timer = &tcp_sk(ssk)->pacing_timer;
+
+		/* The timer callback takes the subflow's BH lock. */
+		lock_sock_nested(ssk, SINGLE_DEPTH_NESTING);
+		tcp_sk(ssk)->mptcp_pacing = mptcp_pacing_enabled(sk);
+		/* Re-evaluate the deadline, retaining the queued timer's ref. */
+		if (relaxed && hrtimer_cancel(timer))
+			hrtimer_start(timer, 0, HRTIMER_MODE_ABS_PINNED_SOFT);
+		release_sock(ssk);
+	}
+out:
+	release_sock(sk);
+	return ret;
+}
+
 static int mptcp_setsockopt_sol_socket(struct mptcp_sock *msk, int optname,
 				       sockptr_t optval, unsigned int optlen)
 {
@@ -348,6 +391,8 @@ static int mptcp_setsockopt_sol_socket(struct mptcp_sock *msk, int optname,
 	case SO_TIMESTAMPING_NEW:
 		return mptcp_setsockopt_sol_socket_timestamping(msk, optname,
 								optval, optlen);
+	case SO_MAX_PACING_RATE:
+		return mptcp_setsockopt_pacing_rate(msk, optval, optlen);
 	case SO_LINGER:
 		return mptcp_setsockopt_sol_socket_linger(msk, optval, optlen);
 	case SO_RCVLOWAT:
@@ -383,7 +428,6 @@ static int mptcp_setsockopt_sol_socket(struct mptcp_sock *msk, int optname,
 	 * explicitly the sk_protocol field
 	 *
 	 * SO_PEEK_OFF is unsupported, as it is for plain TCP
-	 * SO_MAX_PACING_RATE is unsupported, we must be careful with subflows
 	 * SO_CNX_ADVICE is currently unsupported, could possibly be relevant,
 	 * but likely needs careful design
 	 *
@@ -1610,6 +1654,7 @@ void mptcp_sockopt_sync_locked(struct mptcp_sock *msk, struct sock *ssk)
 	msk_owned_by_me(msk);
 
 	ssk->sk_rcvlowat = 0;
+	tcp_sk(ssk)->mptcp_pacing = mptcp_pacing_enabled((struct sock *)msk);
 
 	/* subflows must ignore any latency-related settings: will not affect
 	 * the user-space - only the msk is relevant - but will foul the
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 6f07544bfe40..7faba3f22012 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -814,6 +814,7 @@ static void subflow_ulp_fallback(struct sock *sk,
 	icsk->icsk_ulp_ops = NULL;
 	rcu_assign_pointer(icsk->icsk_ulp_data, NULL);
 	tcp_sk(sk)->is_mptcp = 0;
+	tcp_sk(sk)->mptcp_pacing = false;
 
 	mptcp_subflow_ops_undo_override(sk);
 }
@@ -1024,6 +1025,14 @@ static struct sock *subflow_syn_recv_sock(const struct sock *sk,
 fallback:
 	if (fallback)
 		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPCAPABLEPASSIVEFALLBACK);
+	/* This child is handed to plain TCP and will have no parent clock. */
+	if (listener->conn) {
+		unsigned long rate = READ_ONCE(listener->conn->sk_max_pacing_rate);
+
+		if (rate != ~0UL)
+			sk_setsockopt(child, SOL_SOCKET, SO_MAX_PACING_RATE,
+				      KERNEL_SOCKPTR(&rate), sizeof(rate));
+	}
 	mptcp_subflow_drop_ctx(child);
 	return child;
 }
