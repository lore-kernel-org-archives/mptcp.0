Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546447;
	b=Ctb8cZDQ23TpXJdkAUR25Is80wwFD/bT+pRqkG4EwtoUDXkPQ2Yudf6u4C85JcJjfBYw
	 LaR9gDomkRTulyVHD/BNxqA9Ex6Rk/STWch7DaDCnQ1y6ER7RXxGUmpf8uvluXx9PBITx
	 wv/WgUMMjqnaE5gvbh+yV+qw3YlyxL8tBPfTNG5ebv5D/sau77jOVlVgC8+Xtmqfh/q6Z
	 iAhhoo8jqOUqMMLVFmDiGuBPslIrTM3oWDAazeGXXXgMpfEtc08PgYo3kMzPe+nUsDkUf
	 XbH32mtNU0kFZqQeIMLb7HwVEQV9F7+9t6PS4dDxH8/Miw0BwG4hgt9GC7JJesJ0zfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546447;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xCvAAvY+W+v42ePajPb5lXutwsHBZmFcvVDc/7KKdrE=;
	b=xeFfxZKv10hcvUArYrf4JAQH1yHfK1K0I2kcsBV6kCAL9tOEMP3/x2To+qkNyMR7GZhQ
	 ZYd5NzK4XIlREG3maRZaOt0rSB97cjzXvl2iDrYF6nWlFu5PKrGrBgv6lz+Emm6raJPqO
	 lUK9AAbA9FdHp8dfdvXVDXVNhJws8xAaLlS09/mvIJRUy7aCLCABqimiq5Pr5UX0Oj/he
	 Mg50hWasPcxvApT7vHexMfXD+AnequQ5PbdVE4UAZ40DsKFnsP+6InfvcrVCanOf+aHn8
	 Y4xzZeGruAO/4YpypAon4NRSmxAh/Zek9VxN109AlMX/jmdQKzzfmUwiOBy8H0b+kSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOqXwnh1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7A9606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOqXwnh1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BBB31F000DB;
	Tue, 29 Dec 2026 12:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546447;
	bh=xCvAAvY+W+v42ePajPb5lXutwsHBZmFcvVDc/7KKdrE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FOqXwnh1k3cnfKG0gQa1lydFAHhT4STaLeM/nUgxLbMuXWrJWMykg0jICee9zUc/e
	 Cy7FKWvmHFAXDBdL5KAO7xqePQ8XW36a5V5VDL9PahZXXgswNhKecjAam+Z0qigG50
	 tJxWt0jJbsHvn9QHa+o7kImirw5Z+BV8WKIyeU07aCFd4+it/EcikllKDMyemfaJAR
	 iaTZfM51UnlRYcRFqTP5HT7Jq2Hhe6TA67KJdllAyNxdZPyhvuYq10G+mfeTMAY+Jp
	 LELwQouI63jDDrrfJUtDhmix7DjVbHrdmBvt5vsbHNOPjsm4XdSrTelylx5/qToUhK
	 hhH/DorcoA/Iw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:12:24 +0100
Subject: [PATCH mptcp-next v8 4/9] mptcp: no longer fully_established after
 a fallback
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-mptcp-reset-mpj-early-v8-4-97918e12732b@kernel.org>
References: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
In-Reply-To: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4750; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=XGOo973c58htSAAVV7IJy9zqplLtjsrg56UZrKB7WZE=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNl7CI3t64UGvTdKXS1Ez/fybVrUIe/pt+nZ50UWFfq
 H3pBJ+NHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABPx/cPIcCElhFNoWdayky4m
 UpsDzHTYROad3Loui/lv2ZI1v4ykfjH8D3PgStC11qhefsty2n8P6V0ftqVPU01NPfqPx/Bih9A
 aTgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When a fallback is done, the MPTCP_FALLBACK_DONE bit is set, which is
protected by the fallback lock. That's good, but while at it, the msk
fully established state can also be reset, to easily prevent some
operations.

This is mainly an optimisation to bail early in some situations: with
the PM, or when receiving an MP_JOIN. This is not a protection that
requires locks to avoid races: the fallback lock and other variables are
there for that.

Some effects are visible after a fallback: the userspace PM now gets
-ENOTCONN when creating a subflow, instead of sending a SYN + MP_JOIN
failing later, and the MP_JOIN subflows still being established are now
rejected with a counter: MPJoinNotEstablished on the active side, and
MPJoinRejected on the passive side.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v8:
 - Also mention the fallback in the description of MPJoinNotEstablished,
   and in a comment. (Clashiko)
 - Note (Clashiko): with the userspace PM, the entry of a known address
   is removed after this new -ENOTCONN, as with the other errors: fixed
   by "mptcp: pm: userspace: keep known addr on connect error", in
   another series.
 - Note (Clashiko): MPJoinNotEstablished is only checked on the passive
   side by the selftests: pre-existing.
v6:
 - Commit message: drop the reset reason: not sent after a fallback.
 - Note (Clashiko): the comment in mptcp_pm_nl_add_addr_received() is
   now updated in patch 1. The MPC endpoint is set before the check in
   mptcp_pm_create_subflow_or_signal_addr(): needed for the half-closed
   connections.
 - Note (Sashiko): fully_established could be set again if another
   subflow is being processed during the fallback: very unlikely, and
   then the behaviour is the same as before this patch.
v4: mention the visible effects, and update two comments. (Clashiko)
---
 net/mptcp/mib.h       | 2 +-
 net/mptcp/pm_kernel.c | 2 +-
 net/mptcp/protocol.c  | 3 ++-
 net/mptcp/subflow.c   | 2 +-
 4 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/mib.h b/net/mptcp/mib.h
index 34a065b9e8dd..756bbf11b7cb 100644
--- a/net/mptcp/mib.h
+++ b/net/mptcp/mib.h
@@ -28,7 +28,7 @@ enum linux_mptcp_mib_field {
 	MPTCP_MIB_MPJOINACKNOMPJOIN,	/* MP_RST: missing MP_JOIN in ACK */
 	MPTCP_MIB_MPJOINACKNOCTX,	/* MP_RST: no subflow context on ACK */
 	MPTCP_MIB_JOINREJECTED,		/* The PM rejected the JOIN request */
-	MPTCP_MIB_MPJOINNOTESTABLISHED,	/* MP_RST: JOIN on not-fully-established msk */
+	MPTCP_MIB_MPJOINNOTESTABLISHED,	/* RST: JOIN on not-fully-established msk, or after a fallback */
 	MPTCP_MIB_JOINSYNTX,		/* Sending a SYN + MP_JOIN */
 	MPTCP_MIB_JOINSYNTXCREATSKERR,	/* Not able to create a socket when sending a SYN + MP_JOIN */
 	MPTCP_MIB_JOINSYNTXBINDERR,	/* Not able to bind() the address when sending a SYN + MP_JOIN */
diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 28513491dc91..bdaf600d907f 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -696,7 +696,7 @@ static void mptcp_pm_nl_add_addr_received(struct mptcp_sock *msk)
 	mptcp_pm_announce_addr(msk, &remote, true);
 	mptcp_pm_addr_send_ack(msk);
 
-	/* Too early to create subflows: only echo this ADD_ADDR */
+	/* Too early, or after a fallback: only echo this ADD_ADDR */
 	if (!READ_ONCE(msk->fully_established)) {
 		WRITE_ONCE(msk->pm.work_pending, true);
 		return;
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index abaacbfbf07c..3175cdf9b3ae 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -94,6 +94,7 @@ bool __mptcp_try_fallback(struct mptcp_sock *msk, int fb_mib)
 		return false;
 	}
 
+	WRITE_ONCE(msk->fully_established, false);
 	msk->allow_subflows = false;
 	set_bit(MPTCP_FALLBACK_DONE, &msk->flags);
 	clear_bit(MPTCP_RTX_ENABLED, &msk->flags);
@@ -4327,7 +4328,7 @@ bool mptcp_finish_join(struct sock *ssk)
 
 	pr_debug("msk=%p, subflow=%p\n", msk, subflow);
 
-	/* mptcp socket already closing? */
+	/* mptcp socket already closing, or after a fallback? */
 	if (!mptcp_is_fully_established(parent)) {
 		MPTCP_INC_STATS(sock_net(parent), MPTCP_MIB_MPJOINNOTESTABLISHED);
 		subflow->reset_reason = MPTCP_RST_EMPTCP;
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 0352a7ea8960..08b428f9c902 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1731,7 +1731,7 @@ int __mptcp_subflow_connect(struct sock *sk, const struct mptcp_pm_local *local,
 	u32 remote_token;
 	int addrlen;
 
-	/* The userspace PM sent the request too early? */
+	/* Too early, e.g. from the userspace PM, or after a fallback? */
 	if (!mptcp_is_fully_established(sk))
 		goto err_out;
 

-- 
2.55.0

