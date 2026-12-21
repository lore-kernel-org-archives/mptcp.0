Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877427;
	b=QUjAOdF3AXA7MV1JNSleF5p6VgxpkTqBKCJ3msbEyLvgfAL5QWpuwUNqIV1CvaTAFk6e
	 5985xqdvCA0jvHtwJEcB51qfW66g4iW1cajoSSoL84xlJy91OJWAk1aub68gTyUVD711I
	 jqkA+VWXjZZqK7/JUgr4ekV1MvZ+8wfmYHlOm/Ml2AsnBwrq0XbJ4AhOrFEY9coUltATK
	 HrdkJx4929PHHecoNuurMSmdbZIxRk4YrqlwCpSkVvDBDZolsvTddlDvKyvjLHmrEc8QD
	 4bT9rIGSzdyipyXN+xyFFCk44eOFqsUBQqB/GBouJtTHhQg5AwZiFrZW+Js/usb3h0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877427;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OLAOVjykZNN9Ye3fP4OyyWFF2N+LhNCg53dhubrTfM0=;
	b=DxRznpu82xYJmDGHZTbsZsP+VtWD6uoTW5SnsFsaAqhK9SMrY/nbEY3apE8brwXFTk8Z
	 dUU3ghSJrtPjApNTo0seCp3ZX9yLFVwUAB7BGYdwm7h+9tAFpz8poAK2IQoqr1c0aWKY2
	 3TuPG39VT2bbceWAWdFJVHg9vCUvMYtSJrnnWkbWI4ppWO60ifQ3PI37pCZnqZvgKM4lf
	 eAoO/9MijBE0Pgx05MhUAMZ4U9GvnnUYctjGQZ8bof5n8ai8GVF+wMnaHjHuF+rbsmDdb
	 bowNq3QRlx0++teOOvxW8Jkv+DqWQG83D64hV8xTuEGUef2JTccPoxMrTxGscXnPBpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idWhqSuI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C226A606B862
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 18:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idWhqSuI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEAD51F000DC;
	Mon, 21 Dec 2026 18:23:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877427;
	bh=OLAOVjykZNN9Ye3fP4OyyWFF2N+LhNCg53dhubrTfM0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=idWhqSuIp8v9GKOdsKnysHhS7GhKhfVZmGu1FJCVc0jq64Ub/ZI0DbNFB7cxX/dQt
	 Afn3Xny0DAKOOC3VPRYSLvDwoOniOQRI0bO1bF2Q/xQvhKQP31qd7fGqxQ4FkAYRW2
	 m44AYwesj5tB2V8dEaE/IHZfFdoEJ3dJDD79+lnUicbh2lNEwqUITne22nbz4cyai6
	 BsNUlicSoTzNe76CsMUyjYCY0tLhjiTstwuZTUvy6UzsBhc5K70uCB+LItIQ5Qa6IA
	 8/5UjptIDtpzFa6b/8kRfpdKN4k2C5FGCMy5TnHPC69fvD4AwgeFjfMokqNI63U1+z
	 Z4ZepBS99QJ3g==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 19:23:30 +0100
Subject: [PATCH mptcp-next v6 2/8] mptcp: no longer fully_established after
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
Message-Id: <20261221-mptcp-reset-mpj-early-v6-2-da404548d8e1@kernel.org>
References: <20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1@kernel.org>
In-Reply-To: <20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2848; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=oGQuEhnQZs1/wJQXeYlT94o9+fxFQBGwG5KviYdSAC0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI189Yk+kp3SW15+jKu8e+BH1mWUu2dzjNEi5tC19a9W
 96edPlURykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwET+nWf4n2a40mxHlGXtFWat
 LzqecrPN+h8c+h971Dh6GWfiBwfxvwz/g5q/bO/xst+WZiGkVHJubkCf4vO7wSltmu+DplxbZOD
 OAgA=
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
 net/mptcp/protocol.c | 3 ++-
 net/mptcp/subflow.c  | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 14fca55d4619..963e4b842cd6 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -94,6 +94,7 @@ bool __mptcp_try_fallback(struct mptcp_sock *msk, int fb_mib)
 		return false;
 	}
 
+	WRITE_ONCE(msk->fully_established, false);
 	msk->allow_subflows = false;
 	set_bit(MPTCP_FALLBACK_DONE, &msk->flags);
 	clear_bit(MPTCP_RTX_ENABLED, &msk->flags);
@@ -4321,7 +4322,7 @@ bool mptcp_finish_join(struct sock *ssk)
 
 	pr_debug("msk=%p, subflow=%p\n", msk, subflow);
 
-	/* mptcp socket already closing? */
+	/* mptcp socket already closing, or after a fallback? */
 	if (!mptcp_is_fully_established(parent)) {
 		MPTCP_INC_STATS(sock_net(parent), MPTCP_MIB_MPJOINNOTESTABLISHED);
 		subflow->reset_reason = MPTCP_RST_EMPTCP;
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 85695fe00cc3..12326aae75f8 100644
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

