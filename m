Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799449;
	b=VIW/YCBzC5M3xfRBFofJVv3i+VO6FH4qG+yLcxV0PnoXkKKcvJEjWkrm03+JVHFQLBT0
	 vaNRAgFBEC5cZdpgQhR9EgFTF3E3nwrSQnISlsFrl83Gv80A2wAolIl4d1dNTI6I4rqsY
	 P94DbgmQldg/jdkDNnoHDKwoKHy1sS+aoFlCt7HF2ktyoW89+uCN7Yty1iXxp0g0EMLL3
	 /uhTu0joSvXih+Zoq2QnGFQhuRx/XRIcXSp80w1BYNUFFgeIoK0BizzZcFnuSkrylDXRd
	 ucFClZbZjB/46TfC/Y7TkKZctov8we9IDZkpvc4Q7FmqY78bbZ7WrImlAXJAxyM81VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799449;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0ZyATnmVPVWXy0qPB5ed2fe5bO4SuYgmpsmK1gjwIUQ=;
	b=rEVqulct6LAXeYrimjEyhYHi8IZqARwVmBMwnaxX/QA8bRxuCrJ79cMH8BFoRaZOifgz
	 cP2SStpJCaK9Ir28XIq8APUg4VM2KqK0QPI0QJB0jmKB9P3bTz9WBEliFnTry05mGI5N9
	 6rF6JHVPSu5AyfFJ9eUVq30YRQDgvQbAIsUsbAd9qJ0EOtlKVDDPCVdIptmE+Ipv+14ac
	 WrIyM7L5jMeC26izqYoYkjjIm+Hw4LJ43xgE/Rj/Yh/jGUdhVsi0WAYgemMu6QzI6fxmp
	 kVQnxg88BXzhPna5IIOSGoyG88Dnzr5IBXi8DRed0NbSk+nVgoceu8QDDYL9ZbGWO9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSFGXEGr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CD0606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSFGXEGr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2E721F0092B
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799448;
	bh=0ZyATnmVPVWXy0qPB5ed2fe5bO4SuYgmpsmK1gjwIUQ=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=kSFGXEGrK61i9u7ILMJG2C64edZv6m5f1AjQY1lDEWd/83K5Rt+e36Ul+r45Dut5t
	 DBlhkTWMArSrAAp8cAv7i6HB2hUZK02EhOGIs3Z6nGc15OIUQIp0JH/LMdS4hZv5R9
	 UG00rQWPDDzU6FgSnuNUZGP82jjE6O4nuK2lhfpgbbo8LWLtJ/+SSbBMNG2GFfUnm7
	 wOsos20C5rA6TgNJRSG3QZ0iVlzNMzHG2VCgeze0/oj2b+YND7/1AVrXbG8s+Ssxar
	 66fWvunjv76wMV2Ru7sB5CzxcTo3mKMAxFiGFxkgZy7688u6qkFgyM55Ya5XR6yhJV
	 cKkzd33o4kWvw==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v13 10/10] mptcp: forward ICMP errors to the msk error queue
Date: Wed,  9 Dec 2026 14:57:08 +0800
Message-ID: <decf23dcf7a339cc94492dd72bb4d4956625d713.1796798997.git.tanggeliang@kylinos.cn>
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

Now only TX timestamps are forwarded from the subflow error queues to
the msk, ICMP errors are dropped. If the application enables IP_RECVERR
or IPV6_RECVERR before connect(), it can not get any error notification
when the initial subflow handshake fails. This is different from TCP:
poll() does not report POLLERR, and recvmsg(MSG_ERRQUEUE) returns EAGAIN.

Only the initial subflow sends SYN to the peer that connect() specified,
so forward its SO_EE_ORIGIN_ICMP/ICMP6 records when the RECVERR option is
set on the msk. The MP_JOIN handshake errors are kept in the subflow,
because the legacy RECVERR ABI can not carry the per-subflow peer
identity. Also document this behavior.

Signed-off-by: Geliang Tang <geliang@kernel.org>
---
 Documentation/networking/mptcp.rst |  6 ++++++
 net/mptcp/protocol.c               | 27 ++++++++++++++++++++++-----
 2 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/Documentation/networking/mptcp.rst b/Documentation/networking/mptcp.rst
index b6753ffb9c9a..8f91bb4f41c6 100644
--- a/Documentation/networking/mptcp.rst
+++ b/Documentation/networking/mptcp.rst
@@ -126,6 +126,12 @@ Generally, the same value is propagated to all subflows, including the ones
 created after the calls to ``setsockopt()``. eBPF can be used to set different
 values per subflow.
 
+Applications can enable ``IP_RECVERR`` or ``IPV6_RECVERR`` before
+``connect()`` to receive ICMP errors for the initial subflow's handshake.
+A queued error sets ``POLLERR`` and can be read with ``recvmsg(MSG_ERRQUEUE)``
+on the MPTCP socket. Errors from MP_JOIN handshakes stay private to the
+affected subflow.
+
 There are some MPTCP specific socket options at the ``SOL_MPTCP`` (284) level to
 retrieve info. They fill the ``optval`` buffer of the ``getsockopt()`` system
 call:
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 586e03485d77..a63dc316616c 100644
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
+		return inet_test_bit(RECVERR, sk);
+	case SO_EE_ORIGIN_ICMP6:
+		return inet6_test_bit(RECVERR6, sk);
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

