Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799447;
	b=qayYfXIAwu1fwJc7bV/J+AeitdnUl3ENYA2L1D1Vq004eup+sS5i8xxtQqweON4Fd4vX
	 a7C7br5QwBgDYL4n5Q+r/yAF8GyWuGeT8K+2g0P0nQ77A3ml1sFdOo3i9mRx93d9NyGu6
	 o1PsF9glYi1Lpqba5eE5ogfixClDwU1DEtdeHjepGWZ9dFAOuFQkfZi2vhT83aPXCYXey
	 7loQcIvDOMbnGm8wFkjKeyjHkTNvOl1MohR8jhLl4+i5XHM8QbSx2CCxgsL1/m+uUSxNn
	 pULirwyr+w/3NMwk1X1uDbZCCWnSdUzo9rfEm4yiVU8NVNifETc5h37KS7Z3pluMgig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799447;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oEvfIfUTYUKfGy04sXq+01tGsiCCQMzjvFWLkROpvgM=;
	b=WNLAWmeYLVkHu/Cl/J6FeAUtjnAOLmIMmYEhjg8g28TStpNRQLohlfhO8LttdV4Zwfke
	 9AXL+SW8XJl9bfLvpK66xIFBuxKk8f0rwzLgUQsvlkNxWSLhk97CF7KKKs3OdOMFEO8jt
	 5t9Jv6rhCUwDEoSD09XXmQAYp1pcBAhRYHyLk1yT01UKezqyMZXdcYQj/qoFgIb5bqs9a
	 dZcyTBLufoJ1ASx1mrH0q0RMSDTJLT61g0JcS6SHfS0sPZM6G6oH2uVMNscQQDpCmJ7hP
	 uOHYaEDcra/icNvOceQSjM0AdSx3VWT6T3NLZrrNXphHTqOLk2UKaYJBJJHCDgWxbUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VpP/sMjB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A3B606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpP/sMjB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10EA91F00A10
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799447;
	bh=oEvfIfUTYUKfGy04sXq+01tGsiCCQMzjvFWLkROpvgM=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=VpP/sMjBoGSQa++sB5EqBFlwufdNcVUwz5jkd7AiRCw/A/X0HCgFEdLOOfH7VKFZJ
	 31ru1ZJz0OMAFAInW2h+8c+qdZg4zNk5XhvuTj2rUJjsnkD9pNyyG7W0fC9MR83Ntq
	 PIqXwo87UZ3yK86wH57VKhPTdOkuMzEKc3WhYF7KLI18p6pz3zXU2/pg4Gs2V1S1q2
	 tZYT5WnQeswEtFfc/jnI2VaMvyqPiqgrbEa42nDUbdhaX+j9Tluc4nvm/H/XrGEUrg
	 hwLjSNkFVNUx/Inr8oIcXAe0BA1Yqv1Vj+3Sm95TkT2ArU2qenpXaFSYY6d0ov85gT
	 NYSnehgQDZHpg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v13 09/10] mptcp: drop redundant wakeup after errqueue splice
Date: Wed,  9 Dec 2026 14:57:07 +0800
Message-ID: <520ca7409799ce1e28ed337cb08316df90aef0aa.1796798997.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796798997.git.tanggeliang@kylinos.cn>
References: <cover.1796798997.git.tanggeliang@kylinos.cn>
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

sock_queue_err_skb() already calls sk_error_report() for every skb
successfully queued on the msk, so the extra wakeup triggered by the
splice return value is redundant. Drop the moved tracking, make
__mptcp_subflow_splice_errqueue() return void and let
__mptcp_subflow_error_report() wake up the msk only when an error is
actually propagated.

No functional change intended.

Signed-off-by: Geliang Tang <geliang@kernel.org>
---
 net/mptcp/protocol.c | 31 +++++++++----------------------
 1 file changed, 9 insertions(+), 22 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index bffa13c25747..586e03485d77 100644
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

