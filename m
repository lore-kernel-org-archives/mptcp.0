Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721318;
	b=lB/68xlywvaQgIxOIUuXOO9lzh8s/6uDhHOenrIspgggxEZfM28rPMpLSqrNWICi/e3c
	 PACwBe7kB2VRVED0h8tt2UNTsNcRgkSvGR2K7Sw66Wu9Aua8FTTDitPSF8fb5pcgu6773
	 yvAk9AXy63/QDtkcrgL0AM+ICc9G5fQh3b17J4bCmjqoSVVglK57Ejx2HZ1XYPB1wllRk
	 5U3UIKdB4epiDzn+vJ1tzTIvcH1ZVKk13egj37XafvT6fCQdnrhY0LvrlNfz7jdHo0JOE
	 6NyYGWntHteJrNK0X8ePIgDmUHZqP11B4kB/sR3dhNu9DzPyPlXTG31SuwZxJzuEmdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721318;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SId2Q4rDBXjHDQsD6I0ANwzcGJTPLnhL8Ax2SlNBtdQ=;
	b=dt7wGYtxGCV/DbTC848CM/YIEc4th6c9jA0hgIQ1BobieXXeDQzrSJASPQGxClaYWht3
	 xb4n3GDcfA+yGGUepCxQlRMwtuI5gbRBjkFdOkA6ABNJHCL6E1tPpUSO/e+620sbqSgu+
	 Kn6lVECZ5Eq20fKIpYzPt6gi9kts6SjSupkyIqM7eeyKRr0/KxSGeDeC6g/JzTavDF9jE
	 Pqeq3PcOjotMyweyJjsmEP2WhG0lu3iPPyvx+TIKhLFzxuKCXtYT8QPhlZ9n5WFJAB5Zt
	 H6Z+P4HxrKosQoJNmfOkyKZnCpmQnmZCAUPekLtaMtaQxyRbb58MdGCnkvI/t2qzHlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2OC2y4D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED36C606A334
	for <mptcp@lists.linux.dev>; Tue,  8 Dec 2026 09:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2OC2y4D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A060E1F00936
	for <mptcp@lists.linux.dev>; Tue,  8 Dec 2026 09:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721317;
	bh=SId2Q4rDBXjHDQsD6I0ANwzcGJTPLnhL8Ax2SlNBtdQ=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=T2OC2y4Dp9ljEC8aRQE02FvttNlbNzASR7EC8/9nroulMQiFIRGgcfDYdDrkjriNK
	 9X3VP9cj+KrHnUXPjKtNC5imzgB0LE6RxyIDz5HiMHiMvBy1ogKZVUkG2oUv2yIoLy
	 t1Hq772viFmNEcMvvozTkoetdF7aHfvg2JfPUmW+lwHduLdcFPaxxqA1P3JaFg4Nrr
	 g3XjKetIcxfwKELxcefSfZupymnirtNc8ARyzHHwCDjuemVzYuFo1BBMnKxoFR0TO1
	 X3WwKD4u5uizkiuI5nH7RVQQbUEO40FbNa1l58ifMdgWnzXsKHK28895NPiZFuI7zz
	 DeIIU3IZWqErQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next 1/4] mptcp: update mptcp_check_readable
Date: Tue,  8 Dec 2026 17:15:09 +0800
Message-ID: <c78cef7a1e3577b48a07f07a296acb17773c624e.1796720923.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796720923.git.tanggeliang@kylinos.cn>
References: <cover.1796720923.git.tanggeliang@kylinos.cn>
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

From: Gang Yan <yangang@kylinos.cn>

This patch makes mptcp_check_readable() aligned with TCP, and renames it to
mptcp_stream_is_readable(). It will be used in the case of KTLS, because
'prot' will be modified, tls_sw_sock_is_readable() is expected to be called
from prot->sock_is_readable().

Co-developed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Gang Yan <yangang@kylinos.cn>
---
 net/mptcp/protocol.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 14fca55d4619..f41944dfd8d5 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3708,9 +3708,11 @@ void __mptcp_unaccepted_force_close(struct sock *sk)
 	__mptcp_destroy_sock(sk);
 }
 
-static __poll_t mptcp_check_readable(struct sock *sk)
+static bool mptcp_stream_is_readable(struct sock *sk)
 {
-	return mptcp_epollin_ready(sk) ? EPOLLIN | EPOLLRDNORM : 0;
+	if (mptcp_epollin_ready(sk))
+		return true;
+	return sk_is_readable(sk);
 }
 
 static void mptcp_check_listen_stop(struct sock *sk)
@@ -4853,7 +4855,8 @@ static __poll_t mptcp_poll(struct file *file, struct socket *sock,
 		mask |= EPOLLIN | EPOLLRDNORM | EPOLLRDHUP;
 
 	if (state != TCP_SYN_SENT && state != TCP_SYN_RECV) {
-		mask |= mptcp_check_readable(sk);
+		if (mptcp_stream_is_readable(sk))
+			mask |= EPOLLIN | EPOLLRDNORM;
 		if (shutdown & SEND_SHUTDOWN)
 			mask |= EPOLLOUT | EPOLLWRNORM;
 		else
-- 
2.55.0

