Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281248;
	b=zFel4hG+k3xYKSVf4gNrBe9uf9Zp+DA3E4cQCJMAeEy+FDTJAgeIfyfoWsFtsHdMdxKs
	 NOIDazgLJOfjV2BxahanXnWSQyASFGUwZuRBLvISGCOZqGCZxtuYWFSdukJiRjenpQg/b
	 2dPfvhBQyqf0vBRR+3YrW1+mYQ852LRJPIwSAeRRNVdX4mJqrCoipTl0WCVVxtU2gdS3K
	 WzURSjU0mx0vxtpMxhUpO1eD32ylVQiR4Ae3nuIPU7MsKaU/Y9eFrf56guggvAZd6+1dg
	 GGqzmLhV4fb6hsYjDM731h3y3LzWjjrE9FcYSOJ6LCeIhrNP2YxbVvCiqx2yrPpeUiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281248;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pD40JNJUU9eqj3QoAMtTYpjND24mhw4PAcCA0pHKuRE=;
	b=x7Qur1CLDd0F+CXMurja7Gcr0xmQ4sSeqDeAuiBlrhIEtmfbQ1avc0cdY9tUKYYMRoYl
	 u7ylK4aN2Rr22FqLppBkUVoFslhrhYvaQGGfubZfbNSt7b6TLcV61wcCiTBoBQ7sY+zRe
	 TKSSG3/+eUX+5X7+pYFZ+qt5uTod9gKKGO2pMxKe24fO9nyPk0CEcqYBpO7c1NJZStSSO
	 tzJ9+0HDdo713vSz/XMW/S2L8BP6sqkfirVizVLwdyvvN6/TUeo1c9RloSHh9eooz0yU1
	 erE67XLVJK0dRVEI2rd3+AQQpm6fkzTw6c6zglQiCNEcXnYbDHijzwANf0KPjugE55Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ht1xk6ou;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00F8606A32C
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 07:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ht1xk6ou
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6842E1F00893
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 07:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796281248;
	bh=pD40JNJUU9eqj3QoAMtTYpjND24mhw4PAcCA0pHKuRE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=ht1xk6oupTlB8LAZKEhxHYmevPY9fduA7i2sxaOfSmnfuJrHY5yUKdM0O8DJF/kEI
	 /BVViUcZhRlkg3b9YOy6BLrpSXMuLHf7tkvBigZJqHYyL0yRleod51AeIQi96CM+Sv
	 0TlxbD48QfpLPHBTuteg0IesZDQbhD8xOSa4qOjZqJetXygvrocU3/3+sNFrW57FPg
	 NeHY1YNqykSmin7HY+vQcEVQRX/QcNbTNMWsdCVNmStX5mZu4pe57vooB0jGRi/3mO
	 SnzE0TeznK3KurFwSPdKSOzJldPVjWPxRMEJZH033Ze7ro6EJ80VJoqouI3o89FLrv
	 Q2vtEAlM6YoBg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v10 4/4] mptcp: update mptcp_check_readable
Date: Thu,  3 Dec 2026 15:00:32 +0800
Message-ID: <30ce74cf7ef5b96c94148950ecb841399986f97b.1796281059.git.tanggeliang@kylinos.cn>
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
index e93650e36bd8..6cb2ac59e174 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3738,9 +3738,11 @@ void __mptcp_unaccepted_force_close(struct sock *sk)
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
@@ -4868,7 +4870,8 @@ static __poll_t mptcp_poll(struct file *file, struct socket *sock,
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

