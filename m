Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274108;
	b=5rgSIp74UPlJJzKrWFeTlLg1A6McC7fzoApAldXDugZs/v5/toep078l8jJfuUEi0+oe
	 a2QqtagUMj/MRMrE2MWrEnRnxy2HlxNY8/aukMNjEfTDjiyosP493DOTyvYSnff8ajp4x
	 TTrnWW6JZ9rzBlplJ72UJHk/FFt+G02IRq4r44cuKA6aA07n8+r+hQnLUjK3nk0Gol3C/
	 ZNGiAxbi1Xlk+WEBw6ToquqD3+AF+zzXaIpkobPenMILUXe3Kw6QLXMNFE+OsmUpR6h0M
	 Ek/ZpXqZwg7mzZI7XHroYhO+TONHSQG0nmVgLq2AL13NJ7qGYelc0fiRmtcjq6N3LNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274108;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=r2h+N1oRdB+JvArjoB83tAiHvtxB+cCyMWVV+CH/tEM=;
	b=wus2SLSfR4T4E+InhlfzE1AyYpbPTdPCJiCPe1J6+fY4EPd1VsFziexnOA/+sTkIvcuh
	 5G5rjBBapEGCvlRup+zyK79MO1hkjYkAVRYXE+zmNV9f7e70N842TcxzJLGMN0bZJZrH+
	 S2N/2aygU4ydDbLEW/E3D5oLM6Ai46pEJ67Ha/y0pRdg63xanGTSCereRx8Gb0YnE8qml
	 QNkz1GiPf+OtAlUIeGE7zWR56xk+qqZm5VcSy2HS7bCOnF4fSkm9VxE7EirFoOMv28lPF
	 +10qJZZ8TqQyf/FRG8ZysUagSyNzo/kRHeEesm6nV66pXubM14MsrqluabFyJRc0vQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbwdbEjc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF63A606A322;
	Mon, 14 Dec 2026 18:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbwdbEjc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 770AC1F01567;
	Mon, 14 Dec 2026 18:48:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274107;
	bh=r2h+N1oRdB+JvArjoB83tAiHvtxB+cCyMWVV+CH/tEM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YbwdbEjcJKdxeFB7BIvvpo3t2IjNLRbHz/nUaz9+mZwbNcffcEJsznf7iZ8IZerea
	 IQs3UTrdmdjKYTm3Zp66lNMBAV4gklpB8sXZXLji4Qz4cBvRzG6QcNdJ26IdumhTND
	 d7TMqXLKT58b9ZodvfrI2HFQK+J6Wv6UzBFQYY8zIs2d7R1kEAjNCFcX03H2gpi7l1
	 tOo3tR7B8mEl6RMPZTlIZwt1gCuuPCu6mzPLM61dCxlgD4LWzkayUDj702Yk9PRiRo
	 TU0eFEtSU0Z2ZcsYbVJE5EEXeuHpEcDOzkpQVuDREpFi062sU2aiuVDp3V5aJUXsqo
	 HsgbmeoMGmnjg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 14 Dec 2026 19:47:21 +0100
Subject: [PATCH net-next 11/13] mptcp: exclude MSG_PEEK from receive buffer
 autotuning
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-11-93da7d8d2e37@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Lin Lei <llleigoing@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1676; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=bXDCmtcCnaKujGZIkykrwnn4RM49vyCzw5fjPlGW5pU=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVLG+9nctpNkPv7tFdUm19K1vmBp114ZzYkLR+Y5FUN
 c9Fzl85HaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABMJU2f4Z3Az7zXju0dWZzST
 z826LSY/Q/HA7f0qJ5qX89xf8+GPTCfD/5q4b28tlnUWO06r3Gq6iPn8ucXun410yyTNbp5127q
 7hRMA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Lin Lei <llleigoing@gmail.com>

__mptcp_recvmsg_mskq() passes bytes copied by MSG_PEEK to
mptcp_rcv_space_adjust(), although those bytes remain in the receive
queue. Repeated peeks count the same data as new application
consumption and can inflate the receive-memory budget. Subtracting the
unread queue at a measurement boundary cannot undo that repeated count.

The receive path originally skipped this adjustment for MSG_PEEK.
Commit 581302298524 ("mptcp: error out earlier on disconnect") moved
the adjustment calls without preserving that check.

Only adjust receive space for non-peeking reads. Keep the returned
byte count unchanged.

A loopback test leaves a fixed 32 KiB queue unread and peeks 4096 times.
Before this change, sk_rcvbuf grows to the configured 8 MiB limit.
Afterwards, both the budget and the queue remain unchanged, and a
subsequent consuming read returns the original data intact.

Fixes: 581302298524 ("mptcp: error out earlier on disconnect")
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Lin Lei <llleigoing@gmail.com>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index d6a094259e6e..a39c296afb30 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2228,7 +2228,8 @@ static int __mptcp_recvmsg_mskq(struct sock *sk, struct msghdr *msg,
 			break;
 	}
 
-	mptcp_rcv_space_adjust(msk, copied);
+	if (!(flags & MSG_PEEK))
+		mptcp_rcv_space_adjust(msk, copied);
 	return copied;
 }
 

-- 
2.55.0

