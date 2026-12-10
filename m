Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872886;
	b=nE/SsM4XM1UVW5wGkqq0yi+UzI+Il+dZkPp4spW0JAbT+aBsws7whJ7UEdw/x3DSWiiV
	 zfQhjk9FWZ8vaiMHoTXepeeIUdH/Q0x/3S7oF+dIG2jqFFv1qG0aXBs1IRz7nnBIE0Mc1
	 ThutbMM5r2Vk2cTEpzxCk7OmvFqvhf5y/JfKwmxqejuxOoawo26pbBSYnhA2aNktZQeLR
	 uo78kEyyelAuAhYoSyBoo3UOznysEnukLVV5RicRu3nPhV4rkYdl8TLkN6E79TPXANF9o
	 SECFiPyI21wVnWEt+gPajo1P6/ip244oS4aSZS0qH8+c25eZZ5RmLMZeYy15Gj5BivQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872886;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kYBvjgfXWPyunwGyOPSV6ucQHW65gEMVnWfzMaGjN60=;
	b=V9qccyzFQu6tEDt+3dbGhW7gwQ4Ky5za53AvQPiA+mowaG7ZzMktxZCsOFyOR2knhr+z
	 RdbR3bNA0OOColymk5ztHigelqp+HaUO6fbYyz174GMPxOmEPdPiWJEe8ZuZWNtmCki8T
	 8GI5ZTK2OJftx6cSDmsPs44s1GL4Xlw/t6a5/U2aBP5oEs75omS2zPnJlqU6w7l/ag1mK
	 vnfsQDt5jnx2RtrrIq8LRfjDC+r/xpwuPKuLqlJQ58Sm6ILxj7+qRe6f4Oy6c170oEaw1
	 GiQ6do3gRuZQXG9rkMSd7I2vCNyu355d2g3tKoFrihd2/nnL844tvsuAh1TTHXYDVwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N35/QzRg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C66E606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N35/QzRg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD58C1F0092B
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872886;
	bh=kYBvjgfXWPyunwGyOPSV6ucQHW65gEMVnWfzMaGjN60=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=N35/QzRgPUsIYrcJMIjmF+6nqNy1wHHm3z2ydMTe5qvALD+w9hpb3XysE0HfX4FYd
	 h5FJ/GBHr8qmlncAeuZpZaAsLmitv5VnRH9m2NoNKjlUAJX46qO0sDGUCcECI+WXvn
	 hvGG8YuGkpbO6k8Nrkp3vAp0kB1rtfg5Pe+9VQNQBFdeOX7yR18AQpsku9bEk7g4G0
	 3+gdot2SAxINHc1xVtbOSb9f3CoDwoWW2jW5LV+b+hL9L6j6077/CBfMev7a8nzMtm
	 e92CCoBSHs/y0sJDMkpoYxtvZ9L9ujeQv6IrqGhhUf2aRcxOcvhKIr2B8PESUUxZqs
	 H0fb9VjwU65KA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v15 12/14] mptcp: drop redundant wakeup after errqueue splice
Date: Thu, 10 Dec 2026 11:21:05 +0800
Message-ID: <c1323c27f1f2cdbde70be62522bd7a0313d066d3.1796872674.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796872674.git.tanggeliang@kylinos.cn>
References: <cover.1796872674.git.tanggeliang@kylinos.cn>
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
index e2f3058ae388..30a213cc649a 100644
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

