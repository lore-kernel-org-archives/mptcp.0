Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274086;
	b=reuTt4yi8kIUfnKqSGiynHTsdDh0IGEz5eW7kU8Un6lV1fTwIDofSZPebD2Uj3ExZIf3
	 NbmpaQXAOKKKze7aGWe6v3e5rMjt0N2lqObzcH709OCtn+RrQtd8kbmLHvBBe71E2schE
	 kXALGYLRjKheL1pm3sd3Ueid3mz7RdYoo7OLHl0n6TFidv578xkte3b/8gEoEBIfIGpf2
	 Xjh0D5RU3hUgJo3U9TfJyCPtl82JmiOrYeQ7ubLP5l5tV7p2dM9toPfDew7Bx7+GdeFfT
	 wgZ8kTLXKmOq8lO0o3Mgp+5TerVCY7v1hAHsYfIV6y/v51LIZ2cHO7T5QQRQt4Pa7kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274086;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fxHzt4sAtUheIqPm95g8x0G1vtM7D++yW9ya1XOojZ0=;
	b=eRl+oVpPm4zClBxO1dOkxfRe//ykb2ZS88tnKgNmnPs8fLf7Is3nslHnaiWCsOL860U/
	 Usq9tZ+/vogJWUlSxyj+QpQpgbAMRLm4Q4Sx414kAUZXjFUDBj/f2X/CrQJxvWPHxKMiR
	 gHONTuScWv3YU4miIWURIDJOFKFK6Czy1nB1iDACnjhedAdDCYH//+CK2PltDeEagpZFO
	 VP82a54StwLemPYZTHmPlevWhT+3Ro8FsVK5ZV5tthNHgVQsOekIqdWSFc8M1a+n9liqS
	 WVdHFm4x/iPQAAm6S+e5J05/m5gGDzdZd2WsKZfGLeaYDMxZ9o6X/0h3RG3LLraqh2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xj7e376l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B135606A31D;
	Mon, 14 Dec 2026 18:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xj7e376l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B49631F0156C;
	Mon, 14 Dec 2026 18:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274085;
	bh=fxHzt4sAtUheIqPm95g8x0G1vtM7D++yW9ya1XOojZ0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Xj7e376l+oeke09+BVflu4SlkJevhF9AR5QzS7tvejoxSZboTFTLLD+MAorS8gpvH
	 dwrIeQ+Kj1Vs/Toj7JJb5C0D14oqk3Ar7cVGbWkpLRwjQ0hdZnuhncgpJ+xvv3tOnO
	 CkyaW3t8VuZE2cPxsAdIFY0LZ73jKFEUCND5s5/hZ4uJFh2BwyZDREIE23u49Un5rY
	 jiWHdrzVmbxVEJqfrAHiSwcqHROG9MhghKZbprPTgxiQZ8uL9V1W34PMKEjOtXYgJp
	 bDTQ+ein19d6xC+BN+z3jsTy5uIYiTtHprZWPVMTrkpXmzJyGszKRxcng1tNWqR6q7
	 rc1a1vjt7R1iw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 14 Dec 2026 19:47:12 +0100
Subject: [PATCH net-next 02/13] mptcp: clear DEFER_CONNECT on disconnect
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
Message-Id: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-2-93da7d8d2e37@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1896; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=i4jsF9/QUfEJWbwW3JEPUfJYUhapjdpC1t7uyBjdUQU=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVLC+dlNr8rLDLbVqEoL5Td9rx6tcqG1Kvzi/M3jQ7L
 S5MIfZ3RykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwEQyjzEy9CqrbFqt2cPYzdje
 scl1/q7Df3I0HxYqeh81/7Jj4oqSfEaG+29X1eYU/bzXp3NT+M6HaWennFnzUGrpYjPHKn/pv0+
 X8AIA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With TCP_FASTOPEN_CONNECT, mptcp_connect() copies the DEFER_CONNECT bit
of the first subflow to the msk. This bit is cleared on the first
write(), but not when the msk is disconnected, e.g. with
connect(AF_UNSPEC) before any write().

tcp_disconnect() clears this bit on the subflow, but mptcp_disconnect()
leaves it set on the msk. The next write() then goes through
mptcp_sendmsg_fastopen(), and tries to connect the msk again with a NULL
address: mptcp_connect() moves the msk back to SYN_SENT, possibly
allocates a token and increments the MPCapableActive counter, before the
subflow connect() fails. -EINVAL is then returned, instead of -EPIPE.
The stale bit is also reported by the diag interface.

Clear DEFER_CONNECT in mptcp_disconnect(), like tcp_disconnect() does.

This issue has been found by an AI code review agent, while fixing a
similar issue, and confirmed with a new Packetdrill test: a deferred
connect, then connect(AF_UNSPEC), then send(). Without this patch,
send() failed with EINVAL:

  client-TCP_FASTOPEN_CONNECT-disconnect.pkt:35: runtime error in send call: Expected errno 32 (Broken pipe) but got 22 (Invalid argument)

Fixes: a42cf9d18278 ("mptcp: poll allow write call before actual connect")
Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index bcd003252ddf..bc1f85cd0bf5 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3718,6 +3718,7 @@ static int mptcp_disconnect(struct sock *sk, int flags)
 
 	mptcp_check_listen_stop(sk);
 	mptcp_set_state(sk, TCP_CLOSE);
+	inet_clear_bit(DEFER_CONNECT, sk);
 
 	/* The later subflow close can not kick again the tout timer,
 	 * as the msk is already in closed status.

-- 
2.55.0

