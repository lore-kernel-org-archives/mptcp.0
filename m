Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872888;
	b=B+I6cvVXFDjESVBtqDRDHFzD+XtSfcIgVmlg3FqOf92cRDLs+iFXBPaAxyagy46GgdYT
	 vNEhNGoHrnwPOT59IP596db4giaO5i0NbsxUNFhHfCJmCafIME0rqYmYpKRtXz0OJW0h/
	 pXOS9F2R5OYbmkFndL35XLJxNVZLx2e8+qLm223BY+nTN/V9Sf+1OTAfHMVpxIaJZZPCo
	 THCIdkoyyoOYEffbZQyNrKO5nZ9zu54I145dG8nZVyl7Qn91UXjxH/f6fXm81CD+8LbgF
	 mZa87IeBTan8QBOXOy5brmQfQVzdatNcSqolIm4jbbSbgA7u5D6yKCR27DBLmt0DDSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872888;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0lmuxgvvXvlhXnwEOMLgzxAY0ERx0rOOx91Z+uvkxN0=;
	b=XPHWw20kHBQ36qi6yN4ha86+f2kyA1kBjTQC4USRt8yHKnQVCyrciZ9PY5Hu/nBxmXKS
	 OHDFlopsorNw6AoweoIojXE2g7f1uDe2fUorp4SC8zj0s9SrugDq2ZsqTd3Dwo/WbjW0K
	 U6YYOLRusdVzUdig4tVX4q7xM7EOuZ0mOig0Hn7MSq8N7o/WDgu+FmAha8rXYiLmU4HWy
	 QhkhhT+pDWsRpcEZeXC9yh14PCIyR6iqhdOXOt2eobedb4oQioGuWITzi9/5r4Ot5X0NS
	 H0SpsRIRTL6j+fAp1rGzNZv3dWQJCr8DOO4Grx8vCraIW4L2jwvZvvBfB/S121CTQ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjbTU5SM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A2D606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjbTU5SM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02D241F00A14
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872887;
	bh=0lmuxgvvXvlhXnwEOMLgzxAY0ERx0rOOx91Z+uvkxN0=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=ZjbTU5SMxquDgaLwFqAvRxpUQZVZjNTkb3sol5HI3+sBk1QPLGht6naIdAQ1j6y8B
	 70bx7iNqNODhxpfU90p9BqqH609rCgNNfWBYiOcZoNcMWO26HNvhyZUg/DS9ZTDtXb
	 0I2XuD4u8L5ANNnBQF2L7ptH9UzG6R05+XSxHECmFQEQMnKmmaj/JyxoxzpyHwOtSX
	 kzg3rARUIdE1wtIAYK5XC06cNeckLagjb1bhQlROsx9oPLeJ2NU7224E36GrTnSAdN
	 oPXZr6yFPIfLo4oxzMcjEncm3ubRm3SVk/si+cWKvBucFdpuQSW0xPSiyMMIJdyVcT
	 JuhjusP/9foWg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v15 13/14] mptcp: forward ICMP errors to the msk error queue
Date: Thu, 10 Dec 2026 11:21:06 +0800
Message-ID: <431f4a13245ec426ab1078f62f8f16b34c275a4e.1796872674.git.tanggeliang@kylinos.cn>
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

Now only TX timestamps are forwarded from the subflow error queues to
the msk, ICMP errors are dropped. If the application enables IP_RECVERR
or IPV6_RECVERR before connect(), it can not get any error notification
when the initial subflow handshake fails. This is different from TCP:
poll() does not report POLLERR, and recvmsg(MSG_ERRQUEUE) returns EAGAIN.

Only the initial subflow sends SYN to the peer that connect() specified,
so forward its SO_EE_ORIGIN_ICMP/ICMP6 records when the RECVERR option is
set on the subflow. Reading the option from the subflow also keeps this
correct after early fallback, when setsockopt() is delegated to it.
The MP_JOIN handshake errors are dropped, because the legacy RECVERR ABI
can not carry the per-subflow peer identity. Also document this behavior.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 Documentation/networking/mptcp.rst |  5 +++++
 net/mptcp/protocol.c               | 27 ++++++++++++++++++++++-----
 2 files changed, 27 insertions(+), 5 deletions(-)

diff --git a/Documentation/networking/mptcp.rst b/Documentation/networking/mptcp.rst
index b6753ffb9c9a..bd12eb2aa112 100644
--- a/Documentation/networking/mptcp.rst
+++ b/Documentation/networking/mptcp.rst
@@ -126,6 +126,11 @@ Generally, the same value is propagated to all subflows, including the ones
 created after the calls to ``setsockopt()``. eBPF can be used to set different
 values per subflow.
 
+Applications can enable ``IP_RECVERR`` or ``IPV6_RECVERR`` before
+``connect()`` to receive ICMP errors for the initial subflow's handshake.
+A queued error sets ``POLLERR`` and can be read with ``recvmsg(MSG_ERRQUEUE)``
+on the MPTCP socket. Errors from MP_JOIN handshakes are dropped.
+
 There are some MPTCP specific socket options at the ``SOL_MPTCP`` (284) level to
 retrieve info. They fill the ``optval`` buffer of the ``getsockopt()`` system
 call:
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 30a213cc649a..2e44924af719 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -920,12 +920,29 @@ static bool __mptcp_ofo_queue(struct mptcp_sock *msk)
 	return moved;
 }
 
-static bool mptcp_errqueue_skb_forwardable(const struct sk_buff *skb)
+static bool mptcp_errqueue_skb_forwardable(const struct sock *sk,
+					   const struct sock *ssk,
+					   const struct sk_buff *skb)
 {
-	/* Subflow-level ICMP errors are dropped: the legacy RECVERR ABI
-	 * cannot convey their per-subflow peer identity.
+	u8 origin = SKB_EXT_ERR(skb)->ee.ee_origin;
+
+	if (origin == SO_EE_ORIGIN_TIMESTAMPING)
+		return true;
+
+	/* TCP queues ICMP errors for failed handshakes. Only the initial
+	 * subflow's SYN was sent to the peer specified by connect().
 	 */
-	return SKB_EXT_ERR(skb)->ee.ee_origin == SO_EE_ORIGIN_TIMESTAMPING;
+	if (ssk != mptcp_sk(sk)->first)
+		return false;
+
+	switch (origin) {
+	case SO_EE_ORIGIN_ICMP:
+		return inet_test_bit(RECVERR, ssk);
+	case SO_EE_ORIGIN_ICMP6:
+		return inet6_test_bit(RECVERR6, ssk);
+	default:
+		return false;
+	}
 }
 
 static void __mptcp_subflow_splice_errqueue(struct sock *sk, struct sock *ssk)
@@ -936,7 +953,7 @@ static void __mptcp_subflow_splice_errqueue(struct sock *sk, struct sock *ssk)
 		/* sock_queue_err_skb() re-homes skb->sk onto the parent and
 		 * charges sk_rmem_alloc, bounding the queue by sk_rcvbuf.
 		 */
-		if (!mptcp_errqueue_skb_forwardable(skb) ||
+		if (!mptcp_errqueue_skb_forwardable(sk, ssk, skb) ||
 		    sock_queue_err_skb(sk, skb))
 			kfree_skb(skb);
 	}
-- 
2.55.0

