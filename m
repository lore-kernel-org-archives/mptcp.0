Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764610;
	b=ZFkO6CmCwJTAjwJ/CHL/QMq19ZwhYrUh7c/gZbrKqczOdt20WnSO1ZipTFzt3mHWPGiW
	 lLdq3wqODIrJSc0rlycPr3lo5ImKX6hXsDJU54e7IER4ifCuhuoXNYrIStjO0EiSQYo7J
	 +8qmiuUqDcgLsJB5jqroZmBa8m4TPVg/o/OiMX0a81HGESvN+KWZm7Q1ZWc9a7uMYEe3N
	 XxildUhlRcbKl9/u76Qk+ZSFrBOyYSn8ScJd91IWybUDS0FEKGkfgiDHGML6+MJeHBXKn
	 bk8+d8qdvwtucxTB3SsJAHy4OUH64PmuC80Z57eUEh+/nkeVoPR4uTBylOdsbsIOWlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764610;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jNj3zkBZuqkJ4OKT8oumynYgcrnZugl+aR4clpOldu4=;
	b=Cbzx4X+QtPPThdfkqgjEUoj8bp5FFuYeVhJ+ip6jEvNy6WmCoAIm8HCV5nOo/8jvglXK
	 Eb8vqCAOTjk0Mi7SkNVV7ayOn81aPRI9ekiJsC7ngYmuLmUmvYR4DrAZDqD4GO4wHm2GF
	 LVBHGFskDGnwaP2GgTk//d9rFh9/yGMMIlCjvWWKtoAuTw5fdEi1XiVpyMQZE9zMHZKBa
	 EDuMRT1GM1PK0d4YPhn/PiUsyAzn9v9JJWBRG+HoKlbzVTerSxcH6NC5bkWgMgWjsWsRo
	 mNohtDA8u/H9ojcwK1oAPvS8bwTwthW8JOfaCFRli66UBxG8amoJqYO0Wn9W2UyQVUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aajdeNOx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC26606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aajdeNOx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 993B81F000DC;
	Sun, 20 Dec 2026 11:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764610;
	bh=jNj3zkBZuqkJ4OKT8oumynYgcrnZugl+aR4clpOldu4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aajdeNOxqVjVN1VX6uFZLJGNgXPb6m+8XK81KySqwE8XsvgWch4Z7WUyUmcjfK1EQ
	 KcJ0DYCs79WRsG6k3N0jikR2Ci887bFJDvtOYGuR0VJxeJpgeUOxpxZgjJQE6ZdHaB
	 VjCUe0DxtU8GOlFyrMY/Io8S27p4t+VHdhxsPhkqlq+4HXsJPrLW7u6qoP9RKGgqdy
	 vP5ieLC5DMJHbElg+1NPRJhy5hLKWH6W/jYbC7aLNkyU8e5PDKrhE74iAdlIL4OaT+
	 Zx9fzNxezXN75zx16K/Q2XBN6uI0ojZWsnbgIrnPFhQHsUhEGSQiDfdsUhgyPQ61r8
	 5R7Lnlm+r1Kew==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Sun, 20 Dec 2026 12:02:10 +0100
Subject: [PATCH mptcp-next v5 3/7] mptcp: reject MP_JOIN earlier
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
Message-Id: <20261220-mptcp-reset-mpj-early-v5-3-cfe29618da22@kernel.org>
References: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
In-Reply-To: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6482; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=IPTSuwJKXnVdZx73Yc2L9GtlhKxo6wXWQxam6e+YrcM=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLLVt/6KFJTmmhyRf0fCTto87Pstzq3hpepWceZd3yt23
 7IxVN3SUcrCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMJEDDxgZVk5u2HmMe7VXtpvm
 p0Mf/x6wbz8Qcagge1+psZtw4LtJFxkZtoZ9ubIvt94x4rhaYM/vu275AtFPjr+dc+Bw1Y5I7T2
 /GQE=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When a SYN + MP_JOIN is received, it is good to check directly if the
MP_JOIN is allowed, then checking that later at the establishment of the
new subflow.

This avoids situations where the 3WHS is done, then the joined subflow
is rejected.

This changes the behaviour, and the new behaviour is tracked with the
MPJoinDisallowed MIB counter. It is also used instead of MPJoinRejected
with SYN cookies, where joins were already rejected early.
MPJoinRejected is now only used for joins rejected after the SYN+ACK,
e.g. when the limits are reached in the meantime.

Joins received before the connection is fully established are also
rejected early now, as it was already done with SYN cookies. Before,
they were only accepted if the connection got fully established during
the 3WHS of the new subflow.

Note that the MPTCP Join selftests need to be adapted: they expect such
joins to be rejected later. See the next patch.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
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
 net/mptcp/subflow.c | 30 +++++++++++++++++++-----------
 3 files changed, 22 insertions(+), 12 deletions(-)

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
index 34a065b9e8dd..625f65ba0b92 100644
--- a/net/mptcp/mib.h
+++ b/net/mptcp/mib.h
@@ -27,8 +27,9 @@ enum linux_mptcp_mib_field {
 	MPTCP_MIB_JOINACKMAC,		/* HMAC was wrong on ACK + MP_JOIN */
 	MPTCP_MIB_MPJOINACKNOMPJOIN,	/* MP_RST: missing MP_JOIN in ACK */
 	MPTCP_MIB_MPJOINACKNOCTX,	/* MP_RST: no subflow context on ACK */
-	MPTCP_MIB_JOINREJECTED,		/* The PM rejected the JOIN request */
+	MPTCP_MIB_JOINREJECTED,		/* JOIN rejected after the SYN/ACK */
 	MPTCP_MIB_MPJOINNOTESTABLISHED,	/* MP_RST: JOIN on not-fully-established msk */
+	MPTCP_MIB_MPJOINDISALLOWED,	/* RST JOIN early: not-fully-established msk or PM */
 	MPTCP_MIB_JOINSYNTX,		/* Sending a SYN + MP_JOIN */
 	MPTCP_MIB_JOINSYNTXCREATSKERR,	/* Not able to create a socket when sending a SYN + MP_JOIN */
 	MPTCP_MIB_JOINSYNTXBINDERR,	/* Not able to bind() the address when sending a SYN + MP_JOIN */
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 12326aae75f8..af21d48a5c9f 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -117,7 +117,8 @@ static void subflow_req_create_thmac(struct mptcp_subflow_request_sock *subflow_
 	subflow_req->thmac = get_unaligned_be64(hmac);
 }
 
-static struct mptcp_sock *subflow_token_join_request(struct request_sock *req)
+static struct mptcp_sock *subflow_token_join_request(struct request_sock *req,
+						     u8 *reason)
 {
 	struct mptcp_subflow_request_sock *subflow_req = mptcp_subflow_rsk(req);
 	struct mptcp_sock *msk;
@@ -126,12 +127,24 @@ static struct mptcp_sock *subflow_token_join_request(struct request_sock *req)
 	msk = mptcp_token_get_sock(sock_net(req_to_sk(req)), subflow_req->token);
 	if (!msk) {
 		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINNOTOKEN);
+		*reason = MPTCP_RST_EMPTCP;
+		return NULL;
+	}
+
+	/* Racy check: done again when creating the subflow, then the PM and
+	 * the fallback are checked at finish_join time.
+	 */
+	if (!mptcp_can_accept_new_subflow(msk)) {
+		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPJOINDISALLOWED);
+		*reason = MPTCP_RST_EPROHIBIT;
+		sock_put((struct sock *)msk);
 		return NULL;
 	}
 
 	local_id = mptcp_pm_get_local_id(msk, (struct sock_common *)req);
 	if (local_id < 0) {
 		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPJOINNOIDFOUND);
+		*reason = MPTCP_RST_EMPTCP;
 		sock_put((struct sock *)msk);
 		return NULL;
 	}
@@ -255,17 +268,19 @@ static int subflow_check_req(struct request_sock *req,
 			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_TOKENFALLBACKINIT);
 
 	} else if (opt_mp_join && listener->request_mptcp) {
+		u8 reason;
+
 		subflow_req->ssn_offset = TCP_SKB_CB(skb)->seq;
 		subflow_req->mp_join = 1;
 		subflow_req->backup = mp_opt.backup;
 		subflow_req->remote_id = mp_opt.join_id;
 		subflow_req->token = mp_opt.token;
 		subflow_req->remote_nonce = mp_opt.nonce;
-		subflow_req->msk = subflow_token_join_request(req);
+		subflow_req->msk = subflow_token_join_request(req, &reason);
 
 		/* Can't fall back to TCP in this case. */
 		if (!subflow_req->msk) {
-			subflow_add_reset_reason(skb, MPTCP_RST_EMPTCP);
+			subflow_add_reset_reason(skb, reason);
 			return -EPERM;
 		}
 
@@ -283,15 +298,8 @@ static int subflow_check_req(struct request_sock *req,
 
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

