Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008977;
	b=bGobcr0fYgdw9q90DP8dJPmFV4vPs2mia/HSwaLxGKixaueBg1d4Zwzi1hKqGg7VDClr
	 APubArhstJjEI2gcQbM+OJUXwOYo2drHXDwKMdnkIqidxieQJINTvFXrGjJCKZjx45Zpe
	 8V2T7wS425CAXTPA7Wrjt8WtwkqlA3fV9u7c/TOfTx2FFZ/K3l+U4W9/EBO1HUTUfrDAl
	 c0uFZpccX8Eo+rc9QtJ/9mqwASaHPqAmcGGa8qnLoXR4qr0gfDrwZ7O03d3b67blqE4it
	 LCxAFRfbcT7i9+fBloXN6kriajaMCr4SMX3PzCRHE8OEeEPYCffZo4T8qPJiKIJH2Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008977;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vsBQP+zIMpFnaFr24uMzs/WRr5cfS4LhDExSyZnyiTU=;
	b=KTbqPwwiLv9dPfCYxjILFJskbHCHL1ldm4pTSumNTONkF7ODBlTpDfa7oigypLk7GAqQ
	 62k+vS/gyQzvatje/jNdaj2fABEaLwsgiJZucvQFmOoIKG5WZpGjQoIbBJE2J1+JtsLdC
	 7uPuRviofuh7yOLFCFFQjV0ijOG740Q+ZNmOuvb+d0AmMkMC56XC2/gZH+YReqKSL5W7R
	 hPPeUVoUxva/um88Ne0wVshKIa6z7r493x13KuKkePveEt/zaY85p43RrMVyFVEgkm+Ro
	 PrnidmpTHATnHz9YsQZpK91VicHdj8mQDHOdxNS41u6CU5ne/wrvoUWEUPhke8bFczw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WAY4ymRt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85798606A31C
	for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 03:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WAY4ymRt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733CB1F00896
	for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 03:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796008977;
	bh=vsBQP+zIMpFnaFr24uMzs/WRr5cfS4LhDExSyZnyiTU=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=WAY4ymRtjCjPAXsOUYCbhKxheqBA6NuAwyHykqeijwbkneygsQ6xHhY9YacZvM7Iw
	 SXpoJ9G5g5IEM5cugAHDon4nVjHdrMVkZBFX00lxZvkgCgPav9roqazkoyjNw4froS
	 Yb18c6MlcEce2/TkItJqvlV0dNUPCwUwb/4xnswpa6M684y1Edo9Ro9VPKvxPZGWTz
	 hAc0U/NaRLa7c3eGpL25My1EtwTC/OAFxkbzKPdiYoOEWkPi8veVWP7vxn5AyjSpop
	 9k941XDHv948Wi1kI29TCMQtZadBCqe7OGk7/uOvB67JJaqLBTQetHNJL7I7aWAbkb
	 /CPAzDDg2jMlQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-net v5 2/4] mptcp: use SOCK_DONE in mptcp_inq_hint
Date: Mon, 30 Nov 2026 11:22:47 +0800
Message-ID: <eaf9f9fee42e50cb5bb493526799d20ae2090284.1796008859.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796008859.git.tanggeliang@kylinos.cn>
References: <cover.1796008859.git.tanggeliang@kylinos.cn>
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

mptcp_inq_hint() checks sk_state == TCP_CLOSE and RCV_SHUTDOWN to
decide whether to return a non-zero hint when the receive queue is
empty. Switch to sock_flag(sk, SOCK_DONE) to align with tcp_inq_hint().

SOCK_DONE is set when a peer DATA_FIN or fallback FIN is received, in
mptcp_check_data_fin() and __mptcp_subflow_error_report(). It is not
set by __mptcp_close() or local shutdown(SHUT_RD), so on an empty
receive queue after a local shutdown, on a closed or unconnected socket,
or after an abortive close without a prior DATA_FIN, mptcp_inq_hint()
now returns 0 instead of 1.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index c97ec5a4664b..a1a8fb71f21d 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2651,7 +2651,7 @@ static unsigned int mptcp_inq_hint(const struct sock *sk)
 		return (unsigned int)hint_val;
 	}
 
-	if (sk->sk_state == TCP_CLOSE || (sk->sk_shutdown & RCV_SHUTDOWN))
+	if (sock_flag(sk, SOCK_DONE))
 		return 1;
 
 	return 0;
-- 
2.55.0

