Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274112;
	b=ReYcL6mmTR4HkZc0K+GoVBziam9Awq5mOK252limcS0z2A4omswjZCQU+VMbM13YCotM
	 /NfeblpETeFY8Uh8a9irc9RDAbt8YruwTWPla9O0qyuCMaaclFVw0F3DoFQyu/v/yFj+6
	 uTpEP3QsiL/qTsfv4ifAOhIZ1TUReehBQKTW2JyCDr12dey6IjfPmlUQ1OY2e18PZKpMf
	 T8KqwWa1X+4jq7WoZqqKlH/av5Y4fiDSMRbxmEtGN0OiUHXWXBlTVWyKawdKILEgxq1Ek
	 9CR48c9RSRJQUZaz8FiN5elorJzpJxTv6A9BSLE7SOSZFbgXkUoYDGrdJHoLa8Ey+1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274112;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=v6SrcYR52lIzug/CGCiFWly+tXTA6IdbLphNKVMXtAQ=;
	b=q5OSMqmIelO0Rdw05NXOPuYy3neLPRJ4+CEat5RsRQ+yWXu3omcILLdICr1/Ur8yxC5O
	 wt9+HZM1/UFKspk39nPKr2vJ942mQFVaY1/hDzPNCYUpN7VpsZKO8MTNZDcmdr+lurIZM
	 fdbo2IgvdLQWyeqwesnBnmND3ripuXzzV2v9xSEGwBSzgtWCTTHKD7dkitHXgNnUAXtOx
	 P2zKx8TTKgZaMCAQvWIyxje5SDA7Cs0Q8iauVRA4sG9EaPWI14tKmOru+tTfFOYlCPCj/
	 B/vxuBrixhqQooBonzw2kJswUrZy2gKPAcqldBwtZtwZFTDUC3z+yFaYOchd+ubePyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwJNWuvV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CBB606A331;
	Mon, 14 Dec 2026 18:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwJNWuvV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8683D1F01566;
	Mon, 14 Dec 2026 18:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274112;
	bh=v6SrcYR52lIzug/CGCiFWly+tXTA6IdbLphNKVMXtAQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gwJNWuvVCXH0qH5D8ZCtCo2LV+45O6UR79wBRZMAQtn8lcm6T04oVKVUV6mK8J+oi
	 /y1G9i9nPZOox2a9UL3bylb4RT5gvpE6kx2FuPYiEcPXvsyWPpuu7eIBjEhEKghHUL
	 jnoI4zYmg1PNR6iiahckwPLuu7/ukIzJ2UHK0H+ui6/LbZkFvC5DC3McOf3Z+Of3Ah
	 AAxnKD8HfsBmKHA9GGsQRo2Ffn6n1v9LRfrhQGnq350bF9whlgGNLFGxIaegU8J/kR
	 rBtV70NZP3BB2d6C86i6do42DvTODqEaTsLIJXKOtiby3iG0b4MF0n+ttabFZlWq4U
	 uechAW/xthUcA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 14 Dec 2026 19:47:23 +0100
Subject: [PATCH net-next 13/13] mptcp: use SOCK_DONE in mptcp_inq_hint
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
Message-Id: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-13-93da7d8d2e37@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1823; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=frDYxsLjV4hsHtBGAAMv6pXhto5Eytj29BUlWXLISgc=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVLO+cb7S5EHay9IX+MSOzP7KFqaV/TdffsT0tfjR7G
 mfdw0NXO0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACYS1czwT7vi9dvIzNc7trme
 OR/EvWDlx8Z3/xLz3/rUWZ2I7BJ+IcTIsOJR24R3BlODheb1zDhQbLNwTcmdOcxnNLS/KjXpv2O
 8xAMA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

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

This has been reproduced with a new Packetdrill test, checking
TCP_CM_INQ when reading the last data, after a fallback to TCP, and a
reset:

  fallback_rst.pkt:26: runtime error in recvmsg call: Bad data in cmsg 0: expected=0 actual=1

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: no Fixes tag on purpose. The previous hint was harmless: at worst,
one more recvmsg(), returning EOF or the error at once. A backport would
be risky: MPTCP only sets SOCK_DONE since commit de40645ec9a2 ("mptcp:
return EOF after a DATA_FIN, as TCP does"), not in stable yet. Without
it, TCP_CM_INQ would no longer tell userspace to read the EOF.
---
 net/mptcp/protocol.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index dcb0371cdf1f..f6842ac77ffe 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2386,7 +2386,7 @@ static unsigned int mptcp_inq_hint(const struct sock *sk)
 		return (unsigned int)hint_val;
 	}
 
-	if (sk->sk_state == TCP_CLOSE || (sk->sk_shutdown & RCV_SHUTDOWN))
+	if (sock_flag(sk, SOCK_DONE))
 		return 1;
 
 	return 0;

-- 
2.55.0

