Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885205;
	b=vsl2XHCCyyUuIO1vFWxS+bc/9rtUeFmFGs9dcBGSx+rjGSG3U3/8GMTxXJ+8zh+0ysNS
	 wRGDejEoPmG7eHsnZy9D5dCTYtFRAnxqiOTab6U7SxtT6ITzh8I6DqV7Vc+sf425YlFQU
	 70zLiSeqhHAn7w1V/URGbADg5iVOSufy9zXg7ThTqFhWGcoNTDxFL99rTn6VmIuG/rQj3
	 wsEUE3LltbeIQ8unqnhxD2ZS+9qonskq6U4Hs0Hwgdk76RrRUVbwWo1BvIADMXSMIBEzg
	 d+5jdWz9fctjBOL7cxYdIxvYj/77q+aocZzRp1muiXuCbS0JB5QNxxN8HQYVcUF4dzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885205;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+1nGfuXE5nDwO2+v27ygx6D1qQSeLU0H75EIWl+RJeE=;
	b=B5QrWOuQv5ULjloZNsYdi76B7lMVPAnWZ0G2WGv46deIX1tn4AI5t64rRHQ3sMydnDmA
	 +nHsp7nHWeALgx/Dnj2+Xom2kGLPmiqTwRIeGwEJmrzpZpk9wGsT8DLywo6OUnaSFCK1L
	 /RE2X/kwYLAqISs8STiLhXSUBlGrcX+8wN4of3D4d5QTs9GpR7o3cYYu3GJud6kPw6WxG
	 dYx+55arO0/j7lpfY4mRmiiZcnuiylZPtnJ8RkSD8yeurFeXrw4Vll89Rt8dcVf/u8lml
	 cEuK5sDm7+rp/WMiIUTQMw5ce3cuB1PC6PtlFxAEHy92kXYCI0gtzrX06enL2n0MkiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K5VztW/O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23AC6606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K5VztW/O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3861F1F00A11
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885205;
	bh=+1nGfuXE5nDwO2+v27ygx6D1qQSeLU0H75EIWl+RJeE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=K5VztW/OZSEpYK8YUiv/uDJqGfKuN4eTial3Oe4lgjBfktUcHKvBjQzDEBzLFZujf
	 KClUpREzy+vxrLwfOv36o+sOkZ0vphrVlL2kfZrfCFrsVh9Zo5JCNaKBqPDR+Q1pij
	 mKj/GFi97H2Zh+coq/sxZ29YKlpufqk3x9MWOukTjLPOVuo7sBjrRbIiF42c0I/i42
	 hukp6fNEQR+EtjixXzB11zrYcBMC6Rbvp3tj6wmNEHBuAx/d3jZsiXBaZZB/BY3VIB
	 cnR3d1u0Lv0qDo/1O25CFnAbk6AwLNf+/bEi2aElXLjBrfg2aNhir14iayU2aNW8Gy
	 qKf2/b39oxKdw==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v16 11/12] mptcp: forward ICMP errors to the msk error queue
Date: Thu, 10 Dec 2026 14:46:25 +0800
Message-ID: <e9553f6a9d7e320018aaf358977b49772a37e168.1796884991.git.tanggeliang@kylinos.cn>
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

Now only TX timestamps are forwarded from the subflow error queues to
the msk, ICMP errors are dropped. If the application enables IP_RECVERR
or IPV6_RECVERR before connect(), it can not get any error notification
when the initial subflow handshake fails. This is different from TCP:
poll() does not report POLLERR, and recvmsg(MSG_ERRQUEUE) returns EAGAIN.

Only the initial subflow sends SYN to the peer that connect() specified,
so forward its SO_EE_ORIGIN_ICMP/ICMP6 records when the RECVERR option is
set on the subflow. Reading the option from the subflow also respects
per-subflow overrides.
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
index 214c96122952..7d2bafd17bea 100644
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

