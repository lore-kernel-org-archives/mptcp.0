Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274090;
	b=ZEvsPBIyP1k6T4+aQfb1LyGaVHviKYz387Zh+lTwu+xyQjKwWDRlAZGSm5kr0EuO+APn
	 BQL7I2gkV+2mH/b3jTzgPI+qs4so42InnLW9bulB75QRPo2JQOlMfrXpb/TSTAtGf4j4F
	 2OErpe2bNVr4/JVl/nkzsTV7Xgoq4X6gzkCRoQP2VH5dv3D3CXG3VbRgaZMfb6QDglIAG
	 VpVNiRqdCgLCXr4h/zgPo29VUJ7ZGQX1ycxzJ9mYNVtlmGJSmjUprBlI068WrNoiU/DCi
	 VBs/0hrdw9XhNlIqaIjDzv3u2xyhcI2DiCWQodrw9dGPvRAfuE+0LTfYKgpfKmN680g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274090;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3S6gd3wHsXxbfcgljkFwWVPh+OqOMBkicesx1dHKwFk=;
	b=JRzmSde2bRdczjsscs8Mu6L1OWU/zzHqoQ9k+mB7HdnOj1bNT+fwadFT4QkATsSgmsEj
	 mjM/qQ+DLfouBhfS23ntHG64LQVmT2t66CBybmr30oTb/gZeEjWYkX9KQt0vxzIY/qO69
	 hETIL/ofUrqE0j1a9b1+I5VUXVe6HJ1l3T7PnwDcWljgCr578pMQKMW4wI+rCOskk8nLT
	 7DmsuFwtxzk1HkfCIRDPBaIlDP2cRwS/8P3ShBY+b4e6eSEQCIOpAxEVgZ9X4bu1Y4W26
	 yBMFLMOhiVTya7qgOY6GR4VMkSZgc66liimlwoAuB7t4v7O2zKtDK78c2IJT6TL7gdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mp/nPu79";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB2C606A31D;
	Mon, 14 Dec 2026 18:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mp/nPu79
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70C791F00936;
	Mon, 14 Dec 2026 18:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274090;
	bh=3S6gd3wHsXxbfcgljkFwWVPh+OqOMBkicesx1dHKwFk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mp/nPu79/tmpp1jJupBpgOXBZa2tbOtgRsWL60TIARRaZBCe5vMqavyUuAD6vCpaM
	 SfTW25ouTp2K62ijg45qO5bjNZobxHuoTKgUFTRDPrMKlS8kAYf/3KvJJ4OAQzXwez
	 OCOOhC0XhpYJlkus3h6CwSywcgUTaFjJxWmII6vSwnXOW3png7BdDXlYriyDQcuwex
	 HrBPw3IkJRLIAJeD53yhDq2ChlKZsYQ5IA7WTErN0dTzZoi1ubkSI5zZN+cr39DuTY
	 czlqfsf6JP9Xj9f+91cdpuIWJcAsBL0gylOvc28hZzkvFcO5JdrmSs6vrknAWAf7tP
	 i1NVf2oo4Dr0Q==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 14 Dec 2026 19:47:14 +0100
Subject: [PATCH net-next 04/13] mptcp: fastopen: keep listeners and
 connections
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
Message-Id: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-4-93da7d8d2e37@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2660; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=+UVUf5EBo1yEj5D8ND0F1xH1RJdRo8aiiomq6ArvBPM=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVLK8IGu4pX1Z6gSPv5wGB9WcPnjkUkm5+x/Sf2Al3E
 a3Lx057dJSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEzEQ5eR4ZWOfUuhwbY7rt9K
 Xj7n0NFJbg1aY9siNXvL3/Omc1S4mhn++zoo+333vCbxwEVK/IDe339bDMVbXM3F5UT7Hhe0aPz
 mBAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

A sendmsg() with MSG_FASTOPEN on an MPTCP listener fails, e.g. with
EISCONN, as with TCP, but it also closes the listener: after any error,
mptcp_sendmsg_fastopen() retries the disconnect that could have failed
in __inet_stream_connect(), while there is nothing to retry for a
listener. On a connection closed by both sides, with data still to be
read, the same retry also drops this data and the end of the stream.

Skip this disconnect for a listener and for a connected socket:
__inet_stream_connect() returned without trying to disconnect them. They
are then kept as they are, as with TCP.

This issue has been found by an AI code review agent, while reviewing
another fix, and confirmed with a new Packetdrill test: sendto() with
MSG_FASTOPEN on a listener, then a SYN. Without this patch, the SYN got
a reset instead of a SYN-ACK:

  listen_sendto_fastopen.pkt:14: error handling packet: live packet field ipv4_total_length: expected: 60 (0x3c) vs actual: 40 (0x28)

The case of the closed connection has been found by an AI code review
agent (Clashiko), while reviewing a previous version of this patch, and
confirmed with another Packetdrill test: after a shutdown(), data and a
DATA_FIN are received, then sendto() with MSG_FASTOPEN fails with
EISCONN. Without this patch, the data could no longer be read:

  closed_sendto_fastopen.pkt:30: runtime error in read call: Expected result 1000 but got -1 with errno 107 (Transport endpoint is not connected)

Fixes: 7d803344fdc3 ("mptcp: fix deadlock in fastopen error path")
Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 25d58e8a0e95..a98b0a4abc6f 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1938,11 +1938,14 @@ static int mptcp_sendmsg_fastopen(struct sock *sk, struct msghdr *msg,
 		 */
 		if (ret && ret != -EINPROGRESS && ret != -ERESTARTSYS && ret != -EINTR)
 			*copied_syn = 0;
-	} else if (ret && ret != -EINPROGRESS) {
+	} else if (ret && ret != -EINPROGRESS && sk->sk_state != TCP_LISTEN &&
+		   sk->sk_socket->state != SS_CONNECTED) {
 		/* The disconnect() op called by tcp_sendmsg_fastopen()/
 		 * __inet_stream_connect() can fail, due to looking check,
 		 * see mptcp_disconnect().
 		 * Attempt it again outside the problematic scope.
+		 * A listener or a connected socket is not disconnected there,
+		 * as with TCP.
 		 */
 		if (!mptcp_disconnect(sk, 0)) {
 			sk->sk_disconnects++;

-- 
2.55.0

