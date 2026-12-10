Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885203;
	b=Wtfxuz62DmcB9FfEzhCHOY/cEeHzEnQ31YCGamv022GOkT3RSyMKf3UoxTEw0eSVkRUc
	 9cu/ADbYSc2n2CmFEmKtLbmspa+KglMB1fCEVDmnYseGUmaNkigNE3BiR8T3L2C+xUsj7
	 Ah6EbFhpmwXXa7FNZRMusJoT4A4bZMA5r2HRd37rX2T3VtQoGYSAzTpJ0vzPHVxCYo3PK
	 RdrJNiESsjODVXA/1I1GEBwXjSebxb45PQizgYzrMl/ldyX+3bcK9ALgiNtdwVE+51LQ+
	 jMH6zgt5oFDjTgXaquwJ6fsPhlDn4c3aHQfNWmOR8pufkZbd8g/Dylvlfc7F7T8J0dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885203;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MBynQWCkhqjUgYlE+n4JcDqC/HpYcNOV/ynOkVmBBoE=;
	b=QQAfU7EWm4n1TJmMEfeBhM/mCPFzlS88vJTVgiXr/qTu8pn893cZjF/GfLBRP0cGyUVR
	 7Np/B73zV9mGaEMi//o0jPITSS4sHcRzPq8EB9lAZAD4jOORgH2zeqozU4eLt/jidnigc
	 aQk3JB0E21wj6rxqvfkVv+xd+qCg2RoJhVEB73y4QCVFGRp/6kw9JRTMqi0W2ldJHnI2P
	 uMKALKRBJrLqlmQ5OoNEYb+9bLEKxAv691Fg3NDEyABwz2ckqFTlMe+eTtRSMf2N6SN5n
	 0/ad5Yl/jRN0Lfmm+3W2Rl+kRbElvprAAE0sK0PeoEdcGO+doshFo8iZOLl1Ojh2wFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VX1mkYyv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA88606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VX1mkYyv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19CCF1F00A12
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885203;
	bh=MBynQWCkhqjUgYlE+n4JcDqC/HpYcNOV/ynOkVmBBoE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=VX1mkYyvAkbTQK7t6Bvgswr8W/b2EgQ0WCEz5XlM1i+iSwUDCzdtoeL187hKFnd/3
	 mN78MtxbV+Db1h4Wdh4R8om0rchLQzxyuJFiQbEcH3Wy/RXhXhidAEucG3VJAW+hh2
	 KdPFjviw8ZfKnmeYo9SqkVjl5nBOyRPrxhtGExQxVFmWnhHHYSUMroLgcJheDS79SL
	 z2FxQgEnA/arrEAEeoluCIxjAlj4XyCbm16Iw7L0hGP67An8xd9UvwE7ZX8Vois0Pn
	 mJuUIVHq9zCymO4qLbs+iCRN0TyCWu7Ow1wbafHWKgqG4JKH6Uy+WtoTvc0NNvkb64
	 Q3xIQMMc0KA5w==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v16 10/12] mptcp: drop redundant wakeup after errqueue splice
Date: Thu, 10 Dec 2026 14:46:24 +0800
Message-ID: <bc46e5ead275753c0770e3f00e94f1c990c65ce6.1796884991.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796884991.git.tanggeliang@kylinos.cn>
References: <cover.1796884991.git.tanggeliang@kylinos.cn>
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

From: Geliang Tang <tanggeliang@kylinos.cn>

sock_queue_err_skb() already calls sk_error_report() for every skb
successfully queued on the msk, so the extra wakeup triggered by the
splice return value is redundant. Drop the moved tracking, make
__mptcp_subflow_splice_errqueue() return void and let
__mptcp_subflow_error_report() wake up the msk only when an error is
actually propagated.

No functional change intended.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 31 +++++++++----------------------
 1 file changed, 9 insertions(+), 22 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index ff4922f1b144..214c96122952 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -928,44 +928,36 @@ static bool mptcp_errqueue_skb_forwardable(const struct sk_buff *skb)
 	return SKB_EXT_ERR(skb)->ee.ee_origin == SO_EE_ORIGIN_TIMESTAMPING;
 }
 
-static bool __mptcp_subflow_splice_errqueue(struct sock *sk, struct sock *ssk)
+static void __mptcp_subflow_splice_errqueue(struct sock *sk, struct sock *ssk)
 {
 	struct sk_buff *skb;
-	bool moved = false;
 
 	while ((skb = skb_dequeue(&ssk->sk_error_queue))) {
 		/* sock_queue_err_skb() re-homes skb->sk onto the parent and
 		 * charges sk_rmem_alloc, bounding the queue by sk_rcvbuf.
 		 */
 		if (!mptcp_errqueue_skb_forwardable(skb) ||
-		    sock_queue_err_skb(sk, skb)) {
+		    sock_queue_err_skb(sk, skb))
 			kfree_skb(skb);
-			continue;
-		}
-		moved = true;
 	}
-
-	return moved;
 }
 
 static bool __mptcp_subflow_error_report(struct sock *sk, struct sock *ssk)
 {
-	bool propagated = false;
 	int ssk_state;
-	bool report;
 	int err;
 
-	report = __mptcp_subflow_splice_errqueue(sk, ssk);
+	__mptcp_subflow_splice_errqueue(sk, ssk);
 
 	/* only propagate errors on fallen-back sockets or
 	 * on MPC connect
 	 */
 	if (sk->sk_state != TCP_SYN_SENT && !__mptcp_check_fallback(mptcp_sk(sk)))
-		goto out;
+		return false;
 
 	err = sock_error(ssk);
 	if (!err)
-		goto out;
+		return false;
 	/* We need to propagate only transition to CLOSE state.
 	 * Orphaned socket will see such state change via
 	 * subflow_sched_work_if_closed() and that path will properly
@@ -982,16 +974,11 @@ static bool __mptcp_subflow_error_report(struct sock *sk, struct sock *ssk)
 		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | SEND_SHUTDOWN);
 		mptcp_set_state(sk, ssk_state);
 	}
-	report = true;
-	propagated = true;
 
-out:
-	if (report) {
-		/* This barrier is coupled with smp_rmb() in mptcp_poll() */
-		smp_wmb();
-		sk_error_report(sk);
-	}
-	return propagated;
+	/* This barrier is coupled with smp_rmb() in mptcp_poll() */
+	smp_wmb();
+	sk_error_report(sk);
+	return true;
 }
 
 void __mptcp_error_report(struct sock *sk)
-- 
2.55.0

