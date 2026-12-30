Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655767;
	b=AuXvAASmFJdc/BVc0fR+wcfm1eFI/+VV3mmsu4Jnf1waK2nIPcR4pmweSDjR2FWMfuF1
	 IgJt+CBWcqiq9FJKaCNXhFZNvfQE8gWRdlgj6cQ3407Re/GledXDbg7FV6iOBYWKjRHUJ
	 ASxDiFAHK8lk+flMWDD9FgFQkpEEKOWFfj4HQ8tTd8RckShfpfJlQdYTG7BjbL/f/MRpm
	 xKGB9XLolOIV5l2f1MkPK7Ot1E/3SU8MtPLl7nm61Bhl+Zd6/onw2UjHhHMXEko+PLpOV
	 ZOhI2ABr1piggHY/t9h++0hcDULJs/WjClV9ZrCDxmhYwU+z/a2Qu8Ly8ndlKPIBI6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655767;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sawyNAmgEKf9zDczrirWDDyqs6JThqoSJ6MK136zEJ0=;
	b=n3Z7UBvbV7eIS4fPxIKWybaSUraIK9z2IM4We/9v/LiApOEeOgBrfynqkgMommXqI/sz
	 HbBHHiJ8hAxsfICJxPPuNG0sEFPh2s/+yWCsB0LBhkAuHSugyVztQ0F/CgN0nXtcsir/3
	 v6o+ll83aTXMcs6jCIIrps0CIYJl4JbQsMiyLBwQ2YUVVKc6xkBIlgszcsn2nTBNd0SNf
	 TWtpaGrmymO0tvXUzTghCW10GvBE+4Gj/bA63OQGXzKFLhhi8pFYkt3j7Oj3QEeIT22Yi
	 Xr2NAHBBmD869Gq2VbYUgZSlZXjREjPCh9g6/iXpvvGOq277U29pih0nGG8bMIEsu7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yxiielgr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5ED0606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yxiielgr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1360B1F00939;
	Wed, 30 Dec 2026 18:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655766;
	bh=sawyNAmgEKf9zDczrirWDDyqs6JThqoSJ6MK136zEJ0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YxiielgrwcZTLdsydHIGEKss0nslSg14Wj9moWdb7rS4CHxufbcRSwpVpKdrdAc9E
	 lY0BEUbznwZ8xYvZtCJNMZk4f9oWisPHaR6IgKYHy5IZ6HU9+Re+XBYQ+A5L7i8PNM
	 Ndua58tVJzCNiOOzT3Az41jAYQ6ZknqseOE2rBZnPfgzMMHIMTUaeHP+/ST43s/S4r
	 vQdiC31D5rc2MtYZ13LdWHRrThEIMoQWTF692t1m0dCEK468WHxl3m5qu7MeFWVwzw
	 Eyx77jRQl/p1Ui7nRF6L+YXcvyTeRTnm2nzXxxTOF/J542aGaypo2kG/cOw1kUjXpI
	 ra0X7alkijYEQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:35:38 +0100
Subject: [PATCH mptcp-next v9 09/13] mptcp: no longer fully_established
 after a fallback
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
Message-Id: <20261230-mptcp-reset-mpj-early-v9-9-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4386; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=R1Cglv4Ks5c62yqBzHYkKRpFgifDHHNPsaSkKLAZv1E=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJN/TmECr3v5njZSnyMl/betHLTvtJE02qrwz7mxxecv
 elfolvZUcrCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMJGMaob/BatL8iV/BHzZrsi9
 8+HpgmoG4a3GP881rz6htSoncE5iPSPDjhftJte/Vq85lR4afuiLfMwTqbQPDefZH07M9l02124
 yDwA=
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
v9:
 - The comment modified in pm_kernel.c is no longer there, since the new
   version of patch 1. (Clashiko)
 - Note (Clashiko): the description of MPJoinRejected is modified by the
   patch rejecting the joins earlier.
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
 net/mptcp/mib.h      | 2 +-
 net/mptcp/protocol.c | 3 ++-
 net/mptcp/subflow.c  | 2 +-
 3 files changed, 4 insertions(+), 3 deletions(-)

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
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index af757fec53a2..fcc124c22a86 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -94,6 +94,7 @@ bool __mptcp_try_fallback(struct mptcp_sock *msk, int fb_mib)
 		return false;
 	}
 
+	WRITE_ONCE(msk->fully_established, false);
 	msk->allow_subflows = false;
 	set_bit(MPTCP_FALLBACK_DONE, &msk->flags);
 	clear_bit(MPTCP_RTX_ENABLED, &msk->flags);
@@ -4360,7 +4361,7 @@ bool mptcp_finish_join(struct sock *ssk)
 
 	pr_debug("msk=%p, subflow=%p\n", msk, subflow);
 
-	/* mptcp socket already closing? */
+	/* mptcp socket already closing, or after a fallback? */
 	if (!mptcp_is_fully_established(parent)) {
 		MPTCP_INC_STATS(sock_net(parent), MPTCP_MIB_MPJOINNOTESTABLISHED);
 		subflow->reset_reason = MPTCP_RST_EMPTCP;
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 0313bf7afa7e..5200f2f90e14 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1749,7 +1749,7 @@ int __mptcp_subflow_connect(struct sock *sk, const struct mptcp_pm_local *local,
 	u32 remote_token;
 	int addrlen;
 
-	/* The userspace PM sent the request too early? */
+	/* Too early, e.g. from the userspace PM, or after a fallback? */
 	if (!mptcp_is_fully_established(sk))
 		goto err_out;
 

-- 
2.55.0

