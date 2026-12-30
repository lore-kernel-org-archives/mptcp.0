Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655768;
	b=uyH++XDbZdF/mn+kTVWLkYJdRD6Bkvl0k1IepigBaeZe/HP7oCF1w8BYZYVsK95wzrcX
	 qsCQWuesyBRu5B3N810IZ/wpT5F4VnqQot7afNEhlL7bWQoJLxV0BWB5kI0FJjRaBQ4aT
	 UYJFpLOKXlt+GCItFtCYtLbK41qjzFGOK2t4o2zJ0v0cmZaiCgi+Z/MqWDfk3ZgdzC9Qf
	 WfX8j/U5cye9NTjJav63OkpgennEm+4pgWJYeBXQopRfFJo5oDjeABFvq30Ltzz5Gq8fT
	 u70LpusCqDK5ehVXyRrwtSTxmf7QfjoPLxazaRW8jlW8aMZ6JDZYEI5YFv8s8vlWAdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655768;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6oBMtzag5Xc9zAn/xNaKnOfFji6K3jZiwkLzSzW3OlU=;
	b=kyZKFZmAcfuXw7GVHqykZnwugTVUqnY6Eyeqo5jblPIwYe8NDyjTtm+8F2QjzbkXVi+A
	 YTkC+fAb5yKgiA5DcNYZaYCMTze2KFFFmwnc3AlrvEKZKjU/j/4u8LcFDBD9HLGqzoKAV
	 sQ6UgcGJ0+tff7F3XQ2P87abnYtVOur5PtKlD0D01n7qLAkKp5ysOsWdOsNO20urD/Xvq
	 kPoU43pCnfjaWSBcSjkNMTKREJBR51EEXgjl7OR1p2sookAencnOoHlSRHWKKWsrsBInL
	 shQnZZcAXTim7+1yrXU8nOcVj8rChyDgELgzdb16d9Zg6CUOIdTM9qdxNeCGyEEI0SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cqw1g2tr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AB9606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cqw1g2tr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ED451F00939;
	Wed, 30 Dec 2026 18:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655767;
	bh=6oBMtzag5Xc9zAn/xNaKnOfFji6K3jZiwkLzSzW3OlU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Cqw1g2tr6Md1phMlSCyWxBaM3Ga9d8V7xvBb71O7e2hQGGajEs5fxYjPxNITBfZrs
	 83S9yYGzgAYohDIZMcgQuyho4xFRc7p9Bb7mdrf9zaZWGGDvkgmqrwEezp452Lasjp
	 fWuj4Ys4MMaXSJXRN6WWfI+wUT/+2AkA4rqGpH0cQ0hvndraVQoe38oktIFwKMOtPy
	 se650ELoz3EK3xTjkG8ddoujarHpoEWuJ5k3DBF/SMAztFdfA9F717DIIW1b/1zmZi
	 c0pgeEp+jZbjy6F1loTFZIWYR9PJvDrRdCR5KCHdhcSZaWNm3ACNTBOVAyRdYYWr+A
	 Zfvd2+t2ecALQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:35:39 +0100
Subject: [PATCH mptcp-next v9 10/13] mptcp: reject MP_JOIN earlier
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
Message-Id: <20261230-mptcp-reset-mpj-early-v9-10-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6819; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=/DweQID3XN1XlfJxsdF35LG6CYgIERmh6PhtljSMm00=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJN/Tn3SbDePpLa+S5j1/Tow34sm3TuVYRM0KifUyyjN
 3eiVcGfjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIk0rGP4H7ZnR6TsP0H+2kMl
 8qbxPBtXRazXFj1azvFbhqPLVfA9OyPDPObCultT7xycpWhdGZW1yWTm9+0/d/M93Xu5ed2DzZn
 3uAE=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When a SYN + MP_JOIN is received, it is good to check directly if the
MP_JOIN is allowed, then checking that later at the establishment of the
new subflow.

This avoids situations where the 3WHS is done, then the joined subflow
is rejected.

Only do that when it is known that the join will be rejected: no
additional subflows are allowed by the PM, or the connection is not
fully established, e.g. after a fallback. If the limit of subflows has
been reached, the join is still rejected at the end of the 3WHS: when a
subflow is replaced by another one, the new SYN can be received before
having closed the previous one, or even before the RM_ADDR, if it is
sent on a slower path.

This changes the behaviour, and the new behaviour is tracked with the
MPJoinDisallowed MIB counter. MPJoinRejected is now only used for joins
rejected after the SYN+ACK. This is also the case with SYN cookies: the
limit was checked when receiving the SYN, a new subflow replacing
another one could then be rejected.

Joins received before the connection is fully established are also
rejected early now, as it was already done with SYN cookies. Before,
they were only accepted if the connection got fully established during
the 3WHS of the new subflow.

When a join is rejected early, its address and port are no longer
checked: MPJoinNoIdFound, MPJoinPortSynRx or MismatchPortSynRx are then
not incremented, and no implicit endpoint is created.

Note that the MPTCP Join selftests need to be adapted: they expect such
joins to be rejected later. See the next patch.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v9:
 - No longer rejected early when the limit of subflows is reached: a new
   subflow replacing another one was often rejected. (Clashiko)
 - Commit message: mention the counter linked to the address, and the
   implicit endpoints. (Clashiko)
 - Simpler: subflow_token_join_request() is no longer modified, with the
   new patch checking the port before getting an ID.
v8:
 - MPJoinDisallowed description: no RST with SYN cookies. (Clashiko)
 - Commit message: mention the joins still rejected after the SYN+ACK,
   and the counters linked to the ports. (Clashiko)
v5:
 - Commit message: MPJoinRejected is now only used for joins rejected
   after the SYN+ACK, also in its description. (Clashiko)
v4:
 - Move the selftests modifications to the next patch. (Geliang)
 - Comments: mention the checks done later, and the not fully
   established case in the MIB description. (Clashiko)
v3:
 - Mention joins rejected early before the connection is fully
   established. (Sashiko)
 - Note: msk->allow_subflows is not checked early: if it is cleared
   while waiting for the infinite mapping after an MP_FAIL, the join is
   still rejected later on, which is rare and fine.
v2:
 - Explain that mptcp_can_accept_new_subflow() is racy, but OK. (Paolo)
 - no more special case for syncookie, switch to new counter.
 - s/MPJoinDisallow/MPJoinDisallowed/ (+ ed). (Sashiko)
---
 net/mptcp/mib.c     |  1 +
 net/mptcp/mib.h     |  3 ++-
 net/mptcp/subflow.c | 27 +++++++++++++++++++--------
 3 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/net/mptcp/mib.c b/net/mptcp/mib.c
index 608cb568897c..b1710082bbca 100644
--- a/net/mptcp/mib.c
+++ b/net/mptcp/mib.c
@@ -34,6 +34,7 @@ static const struct snmp_mib mptcp_snmp_list[] = {
 	SNMP_MIB_ITEM("MPJoinAckNoCtx", MPTCP_MIB_MPJOINACKNOCTX),
 	SNMP_MIB_ITEM("MPJoinRejected", MPTCP_MIB_JOINREJECTED),
 	SNMP_MIB_ITEM("MPJoinNotEstablished", MPTCP_MIB_MPJOINNOTESTABLISHED),
+	SNMP_MIB_ITEM("MPJoinDisallowed", MPTCP_MIB_MPJOINDISALLOWED),
 	SNMP_MIB_ITEM("MPJoinSynTx", MPTCP_MIB_JOINSYNTX),
 	SNMP_MIB_ITEM("MPJoinSynTxCreatSkErr", MPTCP_MIB_JOINSYNTXCREATSKERR),
 	SNMP_MIB_ITEM("MPJoinSynTxBindErr", MPTCP_MIB_JOINSYNTXBINDERR),
diff --git a/net/mptcp/mib.h b/net/mptcp/mib.h
index 756bbf11b7cb..6e4ea578a358 100644
--- a/net/mptcp/mib.h
+++ b/net/mptcp/mib.h
@@ -27,8 +27,9 @@ enum linux_mptcp_mib_field {
 	MPTCP_MIB_JOINACKMAC,		/* HMAC was wrong on ACK + MP_JOIN */
 	MPTCP_MIB_MPJOINACKNOMPJOIN,	/* MP_RST: missing MP_JOIN in ACK */
 	MPTCP_MIB_MPJOINACKNOCTX,	/* MP_RST: no subflow context on ACK */
-	MPTCP_MIB_JOINREJECTED,		/* The PM rejected the JOIN request */
+	MPTCP_MIB_JOINREJECTED,		/* JOIN rejected after the SYN/ACK */
 	MPTCP_MIB_MPJOINNOTESTABLISHED,	/* RST: JOIN on not-fully-established msk, or after a fallback */
+	MPTCP_MIB_MPJOINDISALLOWED,	/* JOIN rejected at SYN time: not-fully-established msk, or no subflows allowed */
 	MPTCP_MIB_JOINSYNTX,		/* Sending a SYN + MP_JOIN */
 	MPTCP_MIB_JOINSYNTXCREATSKERR,	/* Not able to create a socket when sending a SYN + MP_JOIN */
 	MPTCP_MIB_JOINSYNTXBINDERR,	/* Not able to bind() the address when sending a SYN + MP_JOIN */
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 5200f2f90e14..bd44243f99be 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -101,6 +101,18 @@ static bool mptcp_can_accept_new_subflow(const struct mptcp_sock *msk)
 		 READ_ONCE(msk->pm.accept_subflow));
 }
 
+/* The limits might be reached: checked at the end of the 3WHS, e.g. another
+ * subflow being replaced by this new one might not be closed yet.
+ */
+static bool mptcp_subflows_allowed(const struct mptcp_sock *msk)
+{
+	if (!mptcp_is_fully_established((void *)msk))
+		return false;
+
+	return mptcp_pm_is_userspace(msk) ? mptcp_userspace_pm_active(msk) :
+					    mptcp_pm_get_limit_extra_subflows(msk);
+}
+
 /* validate received token and create truncated hmac and nonce for SYN-ACK */
 static void subflow_req_create_thmac(struct mptcp_subflow_request_sock *subflow_req)
 {
@@ -261,6 +273,12 @@ static int subflow_check_req(struct request_sock *req,
 			return -EPERM;
 		}
 
+		if (!mptcp_subflows_allowed(subflow_req->msk)) {
+			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPJOINDISALLOWED);
+			subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
+			return -EPERM;
+		}
+
 		if (subflow_use_different_sport(subflow_req->msk, sk_listener)) {
 			pr_debug("syn inet_sport=%d %d\n",
 				 ntohs(inet_sk(sk_listener)->inet_sport),
@@ -286,15 +304,8 @@ static int subflow_check_req(struct request_sock *req,
 
 		subflow_req_create_thmac(subflow_req);
 
-		if (unlikely(req->syncookie)) {
-			if (!mptcp_can_accept_new_subflow(subflow_req->msk)) {
-				SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINREJECTED);
-				subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
-				return -EPERM;
-			}
-
+		if (unlikely(req->syncookie))
 			subflow_init_req_cookie_join_save(subflow_req, skb);
-		}
 
 		pr_debug("token=%u, remote_nonce=%u msk=%p\n", subflow_req->token,
 			 subflow_req->remote_nonce, subflow_req->msk);

-- 
2.55.0

