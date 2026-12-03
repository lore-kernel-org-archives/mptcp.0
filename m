Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281247;
	b=NRcjJ57dNVskbby/fNwH7iO+QkamPwQl0okIQsOHlqa1Vao58kfK9Q35xBZuIgeBMqXY
	 6tKTgmDnyzo7qPMeitym1N1ngiKw2q7gKyeg85aL4M2EePN70y/neY4P9V3/GZwS6KFto
	 k/RqVYXSm8dEGe5yvIxpNWJdKLP+kF8Y2XXjn8PALoylZNfza9ziA9uQzIwQvGANpVQLD
	 VNfuP+iWLGAXH8fO6PBXUAf2BB3k69zyAnrNBCnGuIUtHmiHPLiyQLQzQhI9HB0ams145
	 M+VVmZ0CqZ0vg8fkyPpRYp9R4gNFUNIX9Zgw99/RjUMRiDgjTGl6n9MAnYyqReB3ooQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281247;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FYftp/dNF2iJocqPtpOWQWMGytPCCkKyR3YBmFqnaj0=;
	b=xTtVKbEo90193ogG24ftrP+AeQ6EgL9+CYvoSq1mi6cCTHgXXKaeHS67Y8E0o8Zx87Q8
	 RD8xH6hnZtvOByBNb75dKhF5QskiXZxC2o4hx3YHYsX3JvpIxCQwF491u6Jh8bY79a272
	 g1aUQ5LRvjiWGr7owHrMB/hsx9aiQ5vmZiWOi6JEekk51PBnJQ/VGwDXF4LEFKDFXcN40
	 8f7QMYW+FQ4znfMQHWcsMmCnPViQSSsvyKznILzwD94pAEJRC0UDRbgAo2Ae0K8AKBgn+
	 2RsdtukL0XWqf1tC1x3UHbjXMDYKyokOVF/x4y+m3Ww/PHwV1REEXEeA4+UmO9iSgog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9XNF16L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F4A606A330
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 07:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9XNF16L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C08611F0089B
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 07:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796281246;
	bh=FYftp/dNF2iJocqPtpOWQWMGytPCCkKyR3YBmFqnaj0=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=C9XNF16LwrtFqDyKrMPkhKPd95sbM3+To+0S4P7+fjKyvZTJch2t0i/b1eB6tnyo6
	 vzTclmZjpS6DBNyzRog1joSaVs0gNH+tDTMYJORaZxxyDjsBzywT7PZ5HWTMIdU6ta
	 50mzyScMUCpWWdOLLKQ/0g8D+S7kiAlR2Yfa6oGtnlt9G/Zq0gbCkeZyod1glonKxQ
	 uLl86BLNva/9DktXxBs/fXx8ExfOQPRkvIS6w9bY3cN5GDSXWnCnmjIm5JG4C4CYhF
	 6bVjCAlKCejQIj+oWXh1uLfmFX4NepSUrT1aJ1LXvq6nUDJPYVfXp9z3FW4kIsaFKh
	 B6DQTFIyyhmJA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v10 3/4] mptcp: add sendmsg_locked to proto_ops
Date: Thu,  3 Dec 2026 15:00:31 +0800
Message-ID: <9eb553a7bb823f34e485062cde886bdd1039403a.1796281059.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796281059.git.tanggeliang@kylinos.cn>
References: <cover.1796281059.git.tanggeliang@kylinos.cn>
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

MPTCP currently provides a standard sendmsg() implementation which
acquires and releases the socket lock internally. However, certain
upper layers need to call the sendmsg method while the socket lock
is already held.

Split the existing mptcp_sendmsg() into mptcp_sendmsg_locked() which
assumes the caller holds the socket lock, and a tiny wrapper
mptcp_sendmsg() that acquires the lock and calls the locked version.
Add msk_owned_by_me() assertion to enforce the locking requirement.
Expose .sendmsg_locked in both mptcp_stream_ops and mptcp_v6_stream_ops.

Unlike tcp_sendmsg_locked(), mptcp_sendmsg_locked() drops the
MSG_SPLICE_PAGES flag from the mask. Future kTLS and sockmap support
will require additional changes to call through proto_ops->sendmsg_locked
instead of tcp_sendmsg_locked() directly.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 7e0bafef6735..e93650e36bd8 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2131,7 +2131,7 @@ static void mptcp_rate_check_app_limited(struct sock *sk)
 			   !test_bit(MPTCP_RETRANSMIT, &cb_flags);
 }
 
-static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
+static int mptcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t len)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
 	struct page_frag *pfrag;
@@ -2139,12 +2139,12 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	int ret = 0;
 	long timeo;
 
+	msk_owned_by_me(msk);
+
 	/* silently ignore everything else */
 	msg->msg_flags &= MSG_MORE | MSG_DONTWAIT | MSG_NOSIGNAL |
 			  MSG_FASTOPEN | MSG_EOR;
 
-	lock_sock(sk);
-
 	mptcp_rps_record_subflows(msk);
 
 	if (unlikely(inet_test_bit(DEFER_CONNECT, sk) ||
@@ -2263,7 +2263,6 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	}
 
 out:
-	release_sock(sk);
 	return copied;
 
 do_error:
@@ -2276,6 +2275,17 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	goto out;
 }
 
+static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
+{
+	int ret;
+
+	lock_sock(sk);
+	ret = mptcp_sendmsg_locked(sk, msg, len);
+	release_sock(sk);
+
+	return ret;
+}
+
 static void mptcp_rcv_space_adjust(struct mptcp_sock *msk, int copied);
 
 static void mptcp_eat_recv_skb(struct sock *sk, struct sk_buff *skb)
@@ -5094,6 +5104,7 @@ static const struct proto_ops mptcp_stream_ops = {
 	.set_rcvlowat	   = mptcp_set_rcvlowat,
 	.read_sock	   = mptcp_read_sock,
 	.splice_read	   = mptcp_splice_read,
+	.sendmsg_locked	   = mptcp_sendmsg_locked,
 };
 
 static struct inet_protosw mptcp_protosw = {
@@ -5213,6 +5224,7 @@ static const struct proto_ops mptcp_v6_stream_ops = {
 	.set_rcvlowat	   = mptcp_set_rcvlowat,
 	.read_sock	   = mptcp_read_sock,
 	.splice_read	   = mptcp_splice_read,
+	.sendmsg_locked	   = mptcp_sendmsg_locked,
 };
 
 static struct proto mptcp_v6_prot;
-- 
2.55.0

