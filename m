Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808886;
	b=GNKaBiptTqmEsayAf+5rcZ9MSO9ukSAjgh+xlw674hbEvw1xosjLityY67QUvz7tjSC8
	 wFuM9osjWJQT9BxtS3ltt80C6AmEXUl/5h+jtJMTQqiT59u25B7gol8j3yYefES5fAwCi
	 40ds+vPzqFLzuCFIcRzDR2VSQtp0/ha8awfMQ2AKtiC/dEV3azLXMzHfl6nFJFuIi2tlB
	 emhMVYt6+wC1rl1BGFw1t1sem6e7bOFKsBX286iPF5ZDOBg31Kj/eNN40+FJadKig037I
	 2kM2mg+b3HTyjrK8IkJwFqjsNbQEGFTiTvVsi2s090D8cHmEJfL2Pif0AFKwwU6KDMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808886;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WUMJw2NCtZ3N3gdvCik6ieawGLkWLiV8OoC/enGVaeA=;
	b=L1wA85tHQvOLxSbO9WzVvr7bBbzMXy+Ml3uMad56yqTUHn2dwEctuDjMAjGVje20F4ip
	 R2DHxas8vi81q5C8R8ikYBGcT3G6vaGixTNrNvQSuZ3yVzzBmzVVoDrIDlO4u4cgyQzb2
	 n6YJdTGX/rs18nhi1RtFRxqIDd/qjaeryC9KFUK+4jq8n9Dik2Wst42a1605Q4YBr03vs
	 ssLotd/I03PZ9eYStPvqHODjxXq8mojzp4b/cPvVHKjZyZ51U5xXcCz7CPtkXQHLUKi+G
	 bCB8Ctx0UA3GcT4zqxgfsFC4kfuXx6epIO+yCvR6UCg/CF+kthWZ8vVkEI6UezR8KOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHpHyGHd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F6B606A330
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHpHyGHd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BA451F0092B
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808886;
	bh=WUMJw2NCtZ3N3gdvCik6ieawGLkWLiV8OoC/enGVaeA=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=GHpHyGHdVuJB6ULAPDAewgkbNDvQX1sgTpoXsDRorHglaVEKgznC3oUzY97nrQDl2
	 xQJWlFNbHc/IDID3WVAX7cJlX6Czudcq7tkIbVpq30IWNob7lNcYptI9BUuWSQvJeG
	 yjd6Mrfbk41W25zfiAvIEcTgIOsukojAz0N/V5LUI2EqDuRZL0eb3S1otgeWirY4fh
	 V/CKah+VpmkAkkGAGlYVVoRfgMl9cBCk4Bq26hidFdq9cbZ79w5BY67/iYWXhyRRo9
	 uq04wybpycYCxrRm8qMhv835xYm3cfQ8HV7arEsR9opwBIuGPReB/mDL4ltYJJRjNa
	 XDmIR+7sYaamg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v14 10/11] mptcp: drop redundant wakeup after errqueue splice
Date: Wed,  9 Dec 2026 17:34:26 +0800
Message-ID: <5c5c75e1b223d6b6153bca20860469fdcaec31f2.1796808587.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796808587.git.tanggeliang@kylinos.cn>
References: <cover.1796808587.git.tanggeliang@kylinos.cn>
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
index 3f0566d1eb0f..5bb876bc93be 100644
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

