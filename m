Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023987;
	b=wPF++Lju1FJkZkFLE+zXnRkuAx+Qh6IOtAbfUVlWKmZPl82dRkWJd6GB0UTiQKpnBmnz
	 kv8IUP8s+WRWpm1yB3JQ3GqhdPk0awAv9E5hrAuaCMl55gArsU2cthRdCYIg+32RhkxUX
	 45dRcJmofPzBw/oOx4bpRw1120weseaKUNlNCQnWM7+MnxyLULZECRx/tysohbdbVYm95
	 rPsLI6oZ/l+dkRXhF+eUkgkkc1DSYWDUj7R76PLTK9TukI9PFjvpvhtkjeCg0OCKqzNee
	 Cb9l688aH0B1KfS4fEMWMw1kNq9RVML3MJV9Q94q2Erp3I4UQ1aHnIG8yykN8WEUMZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023987;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Fo3x/nPhR8zX3z4EaIJcXKYYU7j/0gPsCVibbUcGPoY=;
	b=LFJdNdw63B778Ox7WbV2EjXQ6KNiA2Do2VUrfe1hQ+PlB866FuO1e4f1wpcWWDqvwIEL
	 KsLQjqtLxCzcoUrRNnM/QuGFbbOI8y4N9bCFHdIqTUJ3jVq9+Iy325OsoauPdVgsiKPh8
	 eJnhRzHuxF3prrfDJvdm7muNeCDAaSTECQ9mfU8BkQ3Lszhs1rbqFK43pOGLCONpzLRn3
	 kF3nPX6OnEYfNBpb2l1nOu0SjROxqDxNU+hzuLAW9RoKmxwc0mlhZpEUYD+pg7+/XDHzq
	 pkl/ulcsKslGbq2gP9Q1aY8KTR/6WTMgTmPBuPMkxJedVebfKOa2fvjVQNu/ZVRv+Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMsuHuvJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08DF606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 11:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMsuHuvJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFA521F000E7;
	Wed, 23 Dec 2026 11:06:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798023986;
	bh=Fo3x/nPhR8zX3z4EaIJcXKYYU7j/0gPsCVibbUcGPoY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CMsuHuvJEZXoFHiAzTqNTI3eYnQhxvXsMcNBiZSuRCqCaJXEXL0YkNs1a761AJQou
	 uBD7NM6QfbfdqNWWW1Lx0bxPNoVvximah/JIFjCNevZ86T92J0d78R8lt8N3SspOtk
	 IVQ2fc9m+LmLzq++JC9xmZoNrCEGZIwGMGD7SNrbcuM+hQ7cpdQia8rK2gnXUqq6RS
	 92qiWSuOLiGPggII4YoK/L+hAXwiPXeNva49qBoyhALCDBS6CJfFEckOyDPLbhMWah
	 +IHgVekaDGdqpIyuobv2eJC/qroiefiLheauSQ75MZMDxnCiT7fUuWu1+QSlAJSc48
	 1CneOKYUwzfog==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 12:05:24 +0100
Subject: [PATCH mptcp-next v7 4/9] mptcp: reject MP_JOIN earlier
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
Message-Id: <20261223-mptcp-reset-mpj-early-v7-4-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6482; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=r+MfMKnrpJDOiaH9LrtoxXfN7sYj4O3pT5VhG6tO4GQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1V6v/uVsw5RLLp81K9f8ktVvKhE0yytrKTuunVa+22
 yXJE6DcUcLCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMJGvygw/1jOZTZ5jt/WhzsEK
 2dkXP4jz8S+8euXXvdMtHyqmT4lRYvhfPvvcRoXfHU7hrvyPRR9HVl78/+aZlZXdO+HrK6N+sOT
 yAAA=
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
index 08b428f9c902..522f7e4a72c0 100644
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

