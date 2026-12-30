Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655765;
	b=BvRR5n8m0PW19ZleTmsCU3R4rQMBNQ7j62qG0f2iWuqiEbo4m9SJyvszALXIDg9cksZz
	 /bs45zeUp8vvEGgsTL/jV0JBycCqsG4eFdjejAWu7lu4sSuw4avjSRi9uqYXKC/qOQYTV
	 blXcQFLO0mVHuLVOxBbS+uaMWhxrSXF+W7WS5p6XKNg3vfd6S3Lbwtr3otAJ7lNedo6IK
	 rJv4SxJNvVij49n14ATcQZj/X8tx3fqNRmnU24X3c0QVvAHIvFySoRCqpnxwzExGvv2gl
	 aImxDa9bg5iIggIVshkUXjmldLZFjTLt/SqPLVBSobd6zQopztoTbvb9l/t2k7bbdNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655765;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3liOvceq4JEarkR500spGItoD7wId4oJK9YFfyDtgck=;
	b=kPKki3r6CUByS4ONTAG35acdPk2f1ws42WCuTnoeE8Jdezt36Qm5HZ4rqnblgb4dMvOC
	 Dq+vdwY/HwHJAKJlPex71WlSOxt4C6kuRay5d9xz8mUUYOOfcwZlXdhkNXmhP7hFskMSH
	 /on+HbwBKxyixKr8XFBg0jduxvN4COyHbCSrJwjlYJyaa+jehHP+e5pgJFRRxXsZqTWuE
	 TC/Op6Cg5bFLM7hqrZQh0Vih2dUcwjRnlCJULZxJpBk/20pw0dVhDSVUv8ODGYv3D3Dz6
	 ZCKgDWdPVHItSu9YDzmS3LhI/UdO3QRZxIU42AWyoHLdGuxMgR/fJ1hA1Dx1JdVt/vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLGLtu70;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB3E606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLGLtu70
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC5071F00939;
	Wed, 30 Dec 2026 18:36:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655765;
	bh=3liOvceq4JEarkR500spGItoD7wId4oJK9YFfyDtgck=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WLGLtu70KATG0bNcimQp07yu2IkB34BPQHqHd/5zsiqtEUOZcAe071qVmqtB4SH2J
	 h2eeUUgedb9zSXqeh9nSzR0+3t7JjSSj4Ha9BkVANTsfryC8Bhaqbu0yaizebbh1iT
	 mfcHCwc3/nGa5XO3DNu6aa77QqOVpdaTl14dzocyh49CWtblQk3vvKj2bnBNpBQkIo
	 Q0tkFHreOu1BvFtd35aF5AC0FaGsy5rTL6cpN8G+a/KoSonEkzrYeLPebq/ViRKwHb
	 xPNCuLGZrIXDw3YD+QzCPfYIq8AGY80UXg4d8VgaA6z/Dj/Xkg+DVcUadEZJkGxPCt
	 ns9LywLmiVnLQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:35:37 +0100
Subject: [PATCH mptcp-next v9 08/13] mptcp: syncookies: retry if token
 bucket is full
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
Message-Id: <20261230-mptcp-reset-mpj-early-v9-8-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4907; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=B+JS9kwz93elepr9Hn6cSnjf2uay21ew6HR1KiR0OB0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJN/dmntK76GLqw8C+zUXmteZoPM+d1xRrOnu+zJ2x+9
 2LunCUnOkpZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACYi7Mbwv/RA/c7A9RYpqp8O
 ih/4s+uJxZ0He/c0PJIUebf9AvOV07UM/9Q01wTl9xffktilHbnjWBOT9ycOy3eH2OU+11m+NW3
 awwkA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With SYN cookies, the token of a new connection is not reserved when
receiving the SYN: only a check is done, to know if it is already used.
But when receiving the ACK, this token is also refused if its bucket is
full, or if it is 0: the connection then falls back to TCP. This can
happen on servers with a lot of connections: a bucket is limited to 4
tokens, and there is one per MB of memory, up to 64K.

Also check that when receiving the SYN: another key is then used, as
without SYN cookies. There is still a small window where this bucket can
be filled by other connections before receiving the ACK: the connection
then still falls back to TCP.

The helper is renamed, because it no longer only checks if this token
exists.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v9: now for -next, on top of "mptcp: syncookies: fall back if token is
    refused": this is only to avoid falling back to TCP, when possible.
    The helper is renamed, and has a description. (Clashiko)
v8: new, for a pre-existing issue found by Clashiko, while reviewing
    "mptcp: subflow: split subflow_check_req()".
---
 net/mptcp/protocol.h |  2 +-
 net/mptcp/subflow.c  |  2 +-
 net/mptcp/token.c    | 23 +++++++++++++++++------
 3 files changed, 19 insertions(+), 8 deletions(-)

diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index f6074729aa83..5bb2a372ea92 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1131,7 +1131,7 @@ void mptcp_token_destroy_request(struct request_sock *req);
 int mptcp_token_new_connect(struct sock *ssk);
 bool mptcp_token_accept(struct mptcp_subflow_request_sock *r,
 			struct mptcp_sock *msk);
-bool mptcp_token_exists(u32 token);
+bool mptcp_token_busy(u32 token);
 struct mptcp_sock *mptcp_token_get_sock(struct net *net, u32 token);
 struct mptcp_sock *mptcp_token_iter_next(const struct net *net, long *s_slot,
 					 long *s_num);
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index d6042b6b25ac..0313bf7afa7e 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -226,7 +226,7 @@ static int subflow_check_req(struct request_sock *req,
 			mptcp_crypto_key_sha(subflow_req->local_key,
 					     &subflow_req->token,
 					     &subflow_req->idsn);
-			if (mptcp_token_exists(subflow_req->token)) {
+			if (mptcp_token_busy(subflow_req->token)) {
 				if (retries-- > 0)
 					goto again;
 				SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_TOKENFALLBACKINIT);
diff --git a/net/mptcp/token.c b/net/mptcp/token.c
index 3429b43a9f7c..a692146ab330 100644
--- a/net/mptcp/token.c
+++ b/net/mptcp/token.c
@@ -127,7 +127,7 @@ int mptcp_token_new_request(struct request_sock *req)
 	}
 
 	hlist_nulls_add_head_rcu(&subflow_req->token_node, &bucket->req_chain);
-	bucket->chain_len++;
+	WRITE_ONCE(bucket->chain_len, bucket->chain_len + 1);
 	spin_unlock_bh(&bucket->lock);
 	return 0;
 }
@@ -174,7 +174,7 @@ int mptcp_token_new_connect(struct sock *ssk)
 
 	WRITE_ONCE(msk->token, subflow->token);
 	__sk_nulls_add_node_rcu((struct sock *)msk, &bucket->msk_chain);
-	bucket->chain_len++;
+	WRITE_ONCE(bucket->chain_len, bucket->chain_len + 1);
 	spin_unlock_bh(&bucket->lock);
 	sock_prot_inuse_add(sock_net(sk), sk->sk_prot, 1);
 	return 0;
@@ -256,16 +256,27 @@ bool mptcp_token_accept(struct mptcp_subflow_request_sock *req,
 	return ret;
 }
 
-bool mptcp_token_exists(u32 token)
+/**
+ * mptcp_token_busy - check if a token is not available for a new connection
+ * @token: token to check, not added yet: with SYN cookies
+ *
+ * Nothing is reserved: this token can still be refused later on by
+ * mptcp_token_new_request(), which also checks the pending requests.
+ *
+ * Return: true if this token is already used, or if its bucket is full.
+ */
+bool mptcp_token_busy(u32 token)
 {
 	struct hlist_nulls_node *pos;
 	struct token_bucket *bucket;
 	struct mptcp_sock *msk;
 	struct sock *sk;
 
-	rcu_read_lock();
 	bucket = token_bucket(token);
+	if (!token || READ_ONCE(bucket->chain_len) >= TOKEN_MAX_CHAIN_LEN)
+		return true;
 
+	rcu_read_lock();
 again:
 	sk_nulls_for_each_rcu(sk, pos, &bucket->msk_chain) {
 		msk = mptcp_sk(sk);
@@ -415,7 +426,7 @@ void mptcp_token_destroy_request(struct request_sock *req)
 	pos = __token_lookup_req(bucket, subflow_req->token);
 	if (pos == subflow_req) {
 		hlist_nulls_del_init_rcu(&pos->token_node);
-		bucket->chain_len--;
+		WRITE_ONCE(bucket->chain_len, bucket->chain_len - 1);
 	}
 
 unlock:
@@ -443,7 +454,7 @@ void mptcp_token_destroy(struct mptcp_sock *msk)
 	pos = __token_lookup_msk(bucket, msk->token);
 	if (!WARN_ON_ONCE(pos != msk)) {
 		__sk_nulls_del_node_init_rcu((struct sock *)pos);
-		bucket->chain_len--;
+		WRITE_ONCE(bucket->chain_len, bucket->chain_len - 1);
 	}
 	spin_unlock_bh(&bucket->lock);
 	WRITE_ONCE(msk->token, 0);

-- 
2.55.0

