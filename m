Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203563;
	b=wIuJh81fQrYSgUO1IT8W0P4ik+ofC0HJWOXlg4RIAUWGVxEPVRQ4qyyLz2HHZLYlhmC5
	 sd2XXwTsc8GAF6/4+GoCMpMCVEnoRhjPcbIkpgyGsnjUaqvUudDhZf0w84QGPaWUlgYof
	 wQ0YhjjvDgjLfJgZeJmK37twOVdfxa4J+Vf3bo06Ek9syS7VD889HhlTvjAg+PPmvuBPB
	 xvy9CNifubJ/ZqnRu5iM1zcdveuitMJU7DrnVMUTj5yQya8zAw4d5RRB5bkPKOwS6FVuh
	 TU03lajsLbfkrjmfUGRaW+o3KHNZaH4kD9w7oEkd9C6ZUEFtrUNzN25R57n3sv3mLKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203563;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/msmfe3hzgSeKBsmWdxyUsS/4jg9aYOI/oJ/FN8EWNs=;
	b=5ohnevPhXPd+oAaHj5jAFAO1q7fO6PVwhsdnbDyx57ePzV7Or/mm4ynqfFrnH/XsvKwv
	 OycdU9y/k+jT3sm1dsou59ea2zQQsP+YWqOirNbzTpcnjx3teXdBwDe52N7hdSar1kW30
	 SCsy5VhRARh0Q2r/MJpB7AHmmIEh/UcgI2T8UD2OXt9xrhn0/3N1r8DlMgimL7cYlWNNF
	 ENmLgTfNFqPr4HxoznSMjuuVI4SVMnPEmhAv25o7UtpsGSHBUpL1SCYdwiJXzrCHKkcEK
	 +w5nCu019iqIPyibO2E4+XZYlPKPg4DYAD0fEa8YnpiuhuUmxJ89MSbWVRkeyeu49Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VC/7op2q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5C2606A31A
	for <mptcp@lists.linux.dev>; Wed,  2 Dec 2026 09:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VC/7op2q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 962881F0089F
	for <mptcp@lists.linux.dev>; Wed,  2 Dec 2026 09:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203563;
	bh=/msmfe3hzgSeKBsmWdxyUsS/4jg9aYOI/oJ/FN8EWNs=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=VC/7op2qLKDT5HW6ttLlgduPG9tDS+POWjDBpzGHoi2UdMxDMzNJbUvlpOo+FfhFP
	 3kqKk0SVZ0r80RKGHdxS4v/RFDpfmA5GzvHpv1YBnn5LbhmmNcrOik4qQYHe0fYTGL
	 rWE0jfxaQ1x5ldDcLd353dgLwCRlBef9hrkORyFkw0aeQxpzklNxNp3GAqMcYuHkL3
	 dL9KK3AcKoUVNZq/IcRCNJFz5zrJ/svs4ZFPKZ09Mc8IaTyeelrfmncBT77YQJKy38
	 LnQaTDF3G2pD/oV9DBOT4OX9g0dZDyj1OxQHyTx1OsHtz4ypIJLWiipghSZFzIcSZZ
	 panTVZyNPOzlw==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v30 3/9] mptcp: use SOCK_DONE in mptcp_inq_hint
Date: Wed,  2 Dec 2026 17:25:39 +0800
Message-ID: <677cdad7f602be06caad416026c35fc90475684d.1796202728.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796202728.git.tanggeliang@kylinos.cn>
References: <cover.1796202728.git.tanggeliang@kylinos.cn>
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
index a6780579fda1..c7c65ba86b3f 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2499,7 +2499,7 @@ static unsigned int mptcp_inq_hint(const struct sock *sk)
 		return (unsigned int)hint_val;
 	}
 
-	if (sk->sk_state == TCP_CLOSE || (sk->sk_shutdown & RCV_SHUTDOWN))
+	if (sock_flag(sk, SOCK_DONE))
 		return 1;
 
 	return 0;
-- 
2.55.0

