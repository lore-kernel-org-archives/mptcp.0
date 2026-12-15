Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353273;
	b=ioS6SOqFnVhBj97nXArklQhBp7+kj7bgwBZOUW9JfnuPjzyZo+/QVVoJi4NtQFq6wXR7
	 KxQ7l7nXJO3Me3+RfCLOR5Q5VRKlEV3NhAG5WMu+Sl9bohQsZylvKBvI8X0/PWtBieGPQ
	 sJoCWEtkYfqP4djamYM8FZmWzE8LPsVtU/Hr/Ql08OIKjajCUAM8O3IzQIzRCQMzcG3cB
	 TQA4v0lEt6385t40jCyemLIoZUEI/J+kSUw9Ib3Hog8qWbRWaqR2Bxi0HNXIY3VKxfAuS
	 b7UIuLgjoRVbW4916WTpYbWcEYWLQU+mMv92xsi51gSQRVGYn1Ke65OuDsBAd2FbAtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353273;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Oe5sDijdXf387akAAADbNEUfvHBIQQQJ8kjbqk+ryLI=;
	b=0+QN5OeoZurKF8XgZsahLlTFL6qa2Clv+1GtlOe5ezHBwkC2i2YmovhI2um7ERXlRRgn
	 POCz1fSpIvuC3p6S+mRZCnasFVYDi7ydwaYycpbvuczbQBanGrX5hvVCcIorOF6trqLXs
	 XyqkAwczSH0WvmahOl/U8O7ihG6agt4zgGqQeb/Fz7lYROgqEN705vYtlTbsXpW6YA2mM
	 MqQS871MJqTzi5FK+of5Y7AZPBdYZCJYK8Ra+2Vgzo4kLdeffFYqqPMkC0h7vfQ+GJ214
	 aU7SHENLWAVUgFwiU6tViA4oCPTYRfkD3blkg7ZoRiztJgus78YouYJ6x96dVjVno8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqIJUvt9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B0B606A322;
	Tue, 15 Dec 2026 16:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqIJUvt9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B70E1F01565;
	Tue, 15 Dec 2026 16:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353273;
	bh=Oe5sDijdXf387akAAADbNEUfvHBIQQQJ8kjbqk+ryLI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DqIJUvt9AwFWmIEHuZ8ac06qSeB3T+fjNdQs/YREfvUZlb69OquWindtwI4SsixFA
	 oJazVIs6vIwHBXJYKEgxyNme6dOd2cEGVm2WOrkKL98x38xAkpOF3uzNUr/AG/OYo+
	 jcbGDGbNG21gT6P+1TZgdjTX+Pw/TygEgogoDdnXFLd0EKEb8+JGBze0ANnZttVaWg
	 CXoQ+aHROdS+D0FgO+dhCNvVm4SspE7wypwGXHElbgQZRKsh/xCQ+dQRX6GjJxyYmN
	 XjW4orba1fineg7AvglL857AkrQNcbeaV5IdFNB0izIaa/cynAz595v+0khubrxCaa
	 i5kPxcxDJhdBw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 15 Dec 2026 17:47:09 +0100
Subject: [PATCH net 4/9] mptcp: set SEND_SHUTDOWN on close by an sf error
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
Message-Id: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-4-39063154cdfb@kernel.org>
References: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
In-Reply-To: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Davide Caratti <dcaratti@redhat.com>, Christoph Paasch <cpaasch@openai.com>, 
 Florian Westphal <fw@strlen.de>, Dmytro Shytyi <dmytro@shytyi.net>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2483; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=cVIPu81+qBW1DwXCLNvvd6C1oAG6lhg10zFcEvmSdtg=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIV89WOzBC5olAsoOq0/cyFxWqTzgq+7z6QX9F04o3iV
 y3li923OkpZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACZSncHIsHO2oFSm2tIp7Kkp
 K/Zu0b4dsJKx/r3z6QmCEyZrNq21WczwPy0+VXzaik83Tmmp6qy9Z81V8n3aC3eltVKdDf9+Rq3
 8wAAA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

After a fallback to TCP, or during the MPC connection, an error on a
subflow is propagated to the MPTCP socket, which moves to TCP_CLOSE.
But sk_shutdown was not updated, while tcp_done() does it. A thread
blocked in send() was then only woken up by the socket error: if
another thread consumed it first, the sender went back to sleep, for
good.

Set SEND_SHUTDOWN here too, after the error, as tcp_done_with_error()
does, not to have poll() reporting a close without error in between.
Setting RCV_SHUTDOWN, as tcp_done() does, would change what recv()
returns once the error has been consumed: this is left for net-next.

This issue has been found by an AI code review agent, while fixing a
similar issue, and confirmed with a reproducer: after a fallback to TCP,
a thread reads and another one writes on the same socket, until the peer
resets the connection. A part of the writers were then still blocked in
send(), and none with TCP or with this patch.

Fixes: 15cc10453398 ("mptcp: deliver ssk errors to msk")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: "mptcp: fallback: ignore errors of MP_JOIN subflows" is going to
be sent to -net later. It fixes __mptcp_subflow_error_report(), closing
the connection after a fallback when the SYN of an MP_JOIN subflow is
refused.

Note: the comment in mptcp_poll() names __mptcp_error_report(), not
__mptcp_subflow_error_report(): pre-existing, can be fixed in net-next.
---
 net/mptcp/protocol.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 2e74d4adb923..2507e865e0f5 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -941,9 +941,13 @@ static bool __mptcp_subflow_error_report(struct sock *sk, struct sock *ssk)
 	/* a FIN received before still leads to EOF, as with TCP */
 	if (sock_flag(ssk, SOCK_DONE) && mptcp_pending_data_fin(sk, NULL))
 		sock_set_flag(sk, SOCK_DONE);
-	if (ssk_state == TCP_CLOSE && !sock_flag(sk, SOCK_DEAD))
-		mptcp_set_state(sk, ssk_state);
 	WRITE_ONCE(sk->sk_err, -err);
+	if (ssk_state == TCP_CLOSE && !sock_flag(sk, SOCK_DEAD)) {
+		/* This barrier is coupled with smp_rmb() in mptcp_poll() */
+		smp_wmb();
+		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | SEND_SHUTDOWN);
+		mptcp_set_state(sk, ssk_state);
+	}
 
 	/* This barrier is coupled with smp_rmb() in mptcp_poll() */
 	smp_wmb();

-- 
2.55.0

