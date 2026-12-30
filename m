Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655770;
	b=eee+PT37inYISqg2V4d6cIY7Z2x6t+MnVKJb6te7eln9PalGw7ZSKvLvWmrxBTZr3cyQ
	 B1fN7/DfzSGM1Ul1lI/3jR6cONMIPXWUXW6IjSa/wSan50Pr0LQMrkfHCSqGYltSzCLCS
	 mN+X+/1hnBzNmMuNM82S9xrJJH6L0LlqNC5lMvhdxt0MJKmLMZqkhVKlT+CwIi2erC0AN
	 vw2OIXogEz8uth+kilyS3QN1Zyvctgx6mMbO8zTXzh5JmZm6VpbFoIrY5TYaKVNDLRn9z
	 5izqoTkR2WwrlxpWCMKKDkOVJ5ciMVc5EU85Um97OBSHYq1ZSuyqZWqXB3WhglsyFUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655770;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1XMkqEmTiv6TIuPEccMGTZFTdqykgoPtfa3xBXfoQ5s=;
	b=Ip7dYmKNt+MnXYGlZ1cg2os95mPguUtYSr0lrLV6MLSUeB80BQKPvVTC/x5u3bcT4D4q
	 RIVC5bNYh07MBrEbokKLfX0axgq2ZLl8CKsuPYM8ybayxX/+R+xEAwPFAb4MeP7nB434b
	 m5cxWLIRYtp18oJEXDKh97X3ra6HW478bvTrFjOkHjBBEV+0XLQlIKKqJmKxKIk8K3gZw
	 uc5rMNtZeOtK4ruXHRFCZmSM+VOwODRWPd2ydWCIuxJLfnmMmsC00HK+F7cX5ltiaou1Q
	 FUu8GAYBdtIB5xAGxTaogi9CAHhc2XN8w6dN6MCKd6b+OmTgrFEISwYNcURcsZLHVyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPI8TMmg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E8A606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPI8TMmg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 671CD1F000CE;
	Wed, 30 Dec 2026 18:36:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655770;
	bh=1XMkqEmTiv6TIuPEccMGTZFTdqykgoPtfa3xBXfoQ5s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UPI8TMmg3Y9G49KUaw46L3ZChvKneTJNtmoBKlphas67l2dNvVpqYe44p8yzsrNyZ
	 w0NLQmqQfa4LhooWXxMyWZn1SQTBXHZmpi24Wx35hqv+I2c3nzTh3m4QBrsH5xQufE
	 T20NwJLMaRRScCOU2cczIAZVyqQx/di6GjCMN1i2wEzWaDazckWDwmEYib1KSiqr4P
	 Z/31ij/RvbPQjezqPFSFrU2au8Jb7QEldoa7tody/x1XFrciSNW4OvAKiZEsfd3YKB
	 /aGvzMV2SFLcb+peujvyjXc96xRiidHUrGyN6+o9yNvl6IwLheS7YVhmJ+IkJSSp8V
	 CWs5rI8NTinXg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:35:41 +0100
Subject: [PATCH mptcp-next v9 12/13] mptcp: subflow: split
 subflow_check_req()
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
Message-Id: <20261230-mptcp-reset-mpj-early-v9-12-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9067; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=UkYAgrkHErTqF+RBPy/+DHP2cSVEtvlEAvm8gKSCAZ4=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJN/blKTsrOUzzsk/1NlVHw6SqWFfdcrtusEBGZ62xnG
 9fnkvyuo5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCLuDowMe2K4Dq2xu7iZd9oN
 nszCTr7pa1xfXT8WVRY+j1lR8fWxcIZ/ult/PFBhiczJXHL7/S9394lvRM5tUDt8dO9TbjmhgNn
 qDAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

subflow_check_req() is quite long, and hard to read: move the code
handling the MP_CAPABLE and the MP_JOIN to two dedicated helpers.

subflow_token_join_request() is no longer needed: it was now only
looking for the token.

This is a pure refactoring, no behavioural changes intended.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v9: rebased on top of the previous patches: the msk is now only released
    in the destructor in case of errors, also before this patch.
v8: more accurate comments. (Clashiko)
v3: keep the original order of the checks. (Clashiko)
v2: new. (Paolo)
---
 net/mptcp/subflow.c | 213 ++++++++++++++++++++++++++++------------------------
 1 file changed, 113 insertions(+), 100 deletions(-)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index bd44243f99be..5323713d9085 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -113,7 +113,7 @@ static bool mptcp_subflows_allowed(const struct mptcp_sock *msk)
 					    mptcp_pm_get_limit_extra_subflows(msk);
 }
 
-/* validate received token and create truncated hmac and nonce for SYN-ACK */
+/* create truncated hmac and nonce for SYN-ACK */
 static void subflow_req_create_thmac(struct mptcp_subflow_request_sock *subflow_req)
 {
 	struct mptcp_sock *msk = subflow_req->msk;
@@ -129,20 +129,6 @@ static void subflow_req_create_thmac(struct mptcp_subflow_request_sock *subflow_
 	subflow_req->thmac = get_unaligned_be64(hmac);
 }
 
-static struct mptcp_sock *subflow_token_join_request(struct request_sock *req)
-{
-	struct mptcp_subflow_request_sock *subflow_req = mptcp_subflow_rsk(req);
-	struct mptcp_sock *msk;
-
-	msk = mptcp_token_get_sock(sock_net(req_to_sk(req)), subflow_req->token);
-	if (!msk) {
-		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINNOTOKEN);
-		return NULL;
-	}
-
-	return msk;
-}
-
 static void subflow_init_req(struct request_sock *req, const struct sock *sk_listener)
 {
 	struct mptcp_subflow_request_sock *subflow_req = mptcp_subflow_rsk(req);
@@ -180,10 +166,113 @@ static int subflow_reset_req_endp(struct request_sock *req, struct sk_buff *skb)
 	return -EPERM;
 }
 
+static int subflow_check_req_mp_join(struct request_sock *req,
+				     const struct sock *sk_listener,
+				     struct sk_buff *skb,
+				     struct mptcp_options_received *mp_opt)
+{
+	struct mptcp_subflow_request_sock *subflow_req = mptcp_subflow_rsk(req);
+	int local_id;
+
+	subflow_req->ssn_offset = TCP_SKB_CB(skb)->seq;
+	subflow_req->mp_join = 1;
+	subflow_req->backup = mp_opt->backup;
+	subflow_req->remote_id = mp_opt->join_id;
+	subflow_req->token = mp_opt->token;
+	subflow_req->remote_nonce = mp_opt->nonce;
+	/* Released in subflow_req_destructor(), or moved to the new subflow */
+	subflow_req->msk = mptcp_token_get_sock(sock_net(req_to_sk(req)),
+						subflow_req->token);
+
+	/* Can't fall back to TCP in this case. */
+	if (!subflow_req->msk) {
+		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINNOTOKEN);
+		subflow_add_reset_reason(skb, MPTCP_RST_EMPTCP);
+		return -EPERM;
+	}
+
+	if (!mptcp_subflows_allowed(subflow_req->msk)) {
+		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPJOINDISALLOWED);
+		subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
+		return -EPERM;
+	}
+
+	if (subflow_use_different_sport(subflow_req->msk, sk_listener)) {
+		pr_debug("syn inet_sport=%d %d\n",
+			 ntohs(inet_sk(sk_listener)->inet_sport),
+			 ntohs(inet_sk((struct sock *)subflow_req->msk)->inet_sport));
+		if (!mptcp_pm_announced_has_ssk(subflow_req->msk, sk_listener)) {
+			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MISMATCHPORTSYNRX);
+			subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
+			return -EPERM;
+		}
+		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINPORTSYNRX);
+	}
+
+	local_id = mptcp_pm_get_local_id(subflow_req->msk,
+					 (struct sock_common *)req);
+	if (local_id < 0) {
+		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPJOINNOIDFOUND);
+		subflow_add_reset_reason(skb, MPTCP_RST_EMPTCP);
+		return -EPERM;
+	}
+	subflow_req->local_id = local_id;
+	subflow_req->request_bkup = mptcp_pm_is_backup(subflow_req->msk,
+						       (struct sock_common *)req);
+
+	subflow_req_create_thmac(subflow_req);
+
+	if (unlikely(req->syncookie))
+		subflow_init_req_cookie_join_save(subflow_req, skb);
+
+	pr_debug("token=%u, remote_nonce=%u msk=%p\n", subflow_req->token,
+		 subflow_req->remote_nonce, subflow_req->msk);
+
+	return 0;
+}
+
+static int subflow_check_req_mp_capable(struct request_sock *req,
+					struct sk_buff *skb)
+{
+	struct mptcp_subflow_request_sock *subflow_req = mptcp_subflow_rsk(req);
+	int err, retries = MPTCP_TOKEN_MAX_RETRIES;
+
+	subflow_req->ssn_offset = TCP_SKB_CB(skb)->seq;
+again:
+	do {
+		get_random_bytes(&subflow_req->local_key,
+				 sizeof(subflow_req->local_key));
+	} while (subflow_req->local_key == 0);
+
+	if (unlikely(req->syncookie)) {
+		mptcp_crypto_key_sha(subflow_req->local_key,
+				     &subflow_req->token,
+				     &subflow_req->idsn);
+		if (mptcp_token_busy(subflow_req->token)) {
+			if (retries-- > 0)
+				goto again;
+			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_TOKENFALLBACKINIT);
+		} else {
+			subflow_req->mp_capable = 1;
+		}
+		return 0;
+	}
+
+	err = mptcp_token_new_request(req);
+	if (err == 0)
+		subflow_req->mp_capable = 1;
+	else if (retries-- > 0)
+		goto again;
+	else
+		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_TOKENFALLBACKINIT);
+
+	return 0;
+}
+
 /* Init mptcp request socket.
  *
- * Returns an error code if a JOIN has failed and a TCP reset
- * should be sent.
+ * Returns an error code if the request has to be rejected, e.g. a JOIN has
+ * failed, and a TCP reset should be sent.
  */
 static int subflow_check_req(struct request_sock *req,
 			     const struct sock *sk_listener,
@@ -225,91 +314,15 @@ static int subflow_check_req(struct request_sock *req,
 		return subflow_reset_req_endp(req, skb);
 	}
 
-	if (opt_mp_capable && listener->request_mptcp) {
-		int err, retries = MPTCP_TOKEN_MAX_RETRIES;
+	if (!listener->request_mptcp)
+		return 0;
 
-		subflow_req->ssn_offset = TCP_SKB_CB(skb)->seq;
-again:
-		do {
-			get_random_bytes(&subflow_req->local_key, sizeof(subflow_req->local_key));
-		} while (subflow_req->local_key == 0);
+	if (opt_mp_capable)
+		return subflow_check_req_mp_capable(req, skb);
 
-		if (unlikely(req->syncookie)) {
-			mptcp_crypto_key_sha(subflow_req->local_key,
-					     &subflow_req->token,
-					     &subflow_req->idsn);
-			if (mptcp_token_busy(subflow_req->token)) {
-				if (retries-- > 0)
-					goto again;
-				SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_TOKENFALLBACKINIT);
-			} else {
-				subflow_req->mp_capable = 1;
-			}
-			return 0;
-		}
-
-		err = mptcp_token_new_request(req);
-		if (err == 0)
-			subflow_req->mp_capable = 1;
-		else if (retries-- > 0)
-			goto again;
-		else
-			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_TOKENFALLBACKINIT);
-
-	} else if (opt_mp_join && listener->request_mptcp) {
-		int local_id;
-
-		subflow_req->ssn_offset = TCP_SKB_CB(skb)->seq;
-		subflow_req->mp_join = 1;
-		subflow_req->backup = mp_opt.backup;
-		subflow_req->remote_id = mp_opt.join_id;
-		subflow_req->token = mp_opt.token;
-		subflow_req->remote_nonce = mp_opt.nonce;
-		subflow_req->msk = subflow_token_join_request(req);
-
-		/* Can't fall back to TCP in this case. */
-		if (!subflow_req->msk) {
-			subflow_add_reset_reason(skb, MPTCP_RST_EMPTCP);
-			return -EPERM;
-		}
-
-		if (!mptcp_subflows_allowed(subflow_req->msk)) {
-			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPJOINDISALLOWED);
-			subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
-			return -EPERM;
-		}
-
-		if (subflow_use_different_sport(subflow_req->msk, sk_listener)) {
-			pr_debug("syn inet_sport=%d %d\n",
-				 ntohs(inet_sk(sk_listener)->inet_sport),
-				 ntohs(inet_sk((struct sock *)subflow_req->msk)->inet_sport));
-			if (!mptcp_pm_announced_has_ssk(subflow_req->msk, sk_listener)) {
-				SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MISMATCHPORTSYNRX);
-				subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
-				return -EPERM;
-			}
-			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINPORTSYNRX);
-		}
-
-		local_id = mptcp_pm_get_local_id(subflow_req->msk,
-						 (struct sock_common *)req);
-		if (local_id < 0) {
-			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPJOINNOIDFOUND);
-			subflow_add_reset_reason(skb, MPTCP_RST_EMPTCP);
-			return -EPERM;
-		}
-		subflow_req->local_id = local_id;
-		subflow_req->request_bkup = mptcp_pm_is_backup(subflow_req->msk,
-							       (struct sock_common *)req);
-
-		subflow_req_create_thmac(subflow_req);
-
-		if (unlikely(req->syncookie))
-			subflow_init_req_cookie_join_save(subflow_req, skb);
-
-		pr_debug("token=%u, remote_nonce=%u msk=%p\n", subflow_req->token,
-			 subflow_req->remote_nonce, subflow_req->msk);
-	}
+	if (opt_mp_join)
+		return subflow_check_req_mp_join(req, sk_listener, skb,
+						 &mp_opt);
 
 	return 0;
 }

-- 
2.55.0

