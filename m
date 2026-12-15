Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353276;
	b=tqCMvzfiUIRJsNutd04u3zKy0F5rnd8wQvVtrKpvEPDomiHoE9vedi+UPTQl1B80bjon
	 YPr1uIi0kSfTyaMoxTy7zFq3gvcrE5yDsAuTrxgtQ3V7Q5Z/rTgMgt2V+mF/JsJUzvgsa
	 0eq3egIm5nUwdDvTO4kTcuu79VlEpi3esKkznqjdv1/dO14WfUkp8Koi7vEohfXVgZVV2
	 8r0WmtZ2tYlGaxKB1LDytwl8gdFJ62lLW/1xXzsaVYsCiygEyioc7bed7Z6TshJsydgDb
	 tiFPZdhrM+zsM0a9NjBTWTuyLkLjiTxK9K/UNDu/ReLs+JHmQf9pCyJvvfNGz7POyyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353276;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=C6vQjsT654kof6HIa3GdySr7WJ0MH8rvFe3qFCPyByA=;
	b=5KH+hlmNKs6cwLLY0RbEI0ShyrR0nBh7RjJAVVVACTsALAkjNbXNQtDAW2EFhDBYtZpD
	 t15hwi6grUfCUragQp1tQGjRa+/mXDOEL9+eX37GMmVsYj7vx/df8AJlUav+oXJpVte/h
	 4BrcpdizAv3odmwvnVGSlEZQlTslhBhyj38tQdHA0/1tkY0wmitv0UgdzBJsbjORhWJi5
	 h5ZNfj0KXmMjsesNKxkrgGZC/VIumGoB9GRnemsxeWIV8bmxUsNGfBR3K7bzwD3O9N2x6
	 NEkPnrSeb3mQNHirYGs38n1E2oOvjZDcgfJgnvy3VGDChCqLf0cVPIKkF+IL0oBJAFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRfyowdX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9496D606A31F;
	Tue, 15 Dec 2026 16:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRfyowdX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9187C1F00936;
	Tue, 15 Dec 2026 16:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353276;
	bh=C6vQjsT654kof6HIa3GdySr7WJ0MH8rvFe3qFCPyByA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GRfyowdXbgCv5HVhuHum/wiqOh8ShsUVtu+3m1ZZFBtLiJOAdufm8u6V5wWtjDka7
	 FmlaHLeVWGf9dOBPJk4yHDwxzgFm5wnBb0E2gC5UHct6o2NPcv+yyEuYpn5weXaXvI
	 Vrj0DQAfKpPUTa0AEgf8CWlMBx9nWnebxgUQznubpuTd4QdPG11Gf3AQWVLzGRGK8D
	 6/Ft8mbu+Mp/HnE+9wFS9rfAxq9feg9jrAqOYt6/7Wm/0T2eWNM4AOlFqmWdqdx8Ug
	 dAwUxnjCDhsrM18YWaBQhJu/BvoQw1lgv42nGLPKqG3bUKL6WEi/Fxe4XV/pfcatc+
	 76OD9yMVhOKow==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 15 Dec 2026 17:47:10 +0100
Subject: [PATCH net 5/9] mptcp: keep room for infinite map after fallback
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
Message-Id: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-5-39063154cdfb@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2974; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=d81PbhD9sG4OxD6TPc7K8rkf1HT8EGp3DTSihrxLp9s=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIV89V5W+TifzH/YWN51O5ZfipWoEHx9O/LRbf4GvVZd
 7DvYZ/WUcrCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMBEHF4a/ktmqRwyaBeuWck9p
 ZLRff1OeU3FjqeXK01Ln51+MMjiUxvBXOGAz26nlItnplfM+KD+LE76++cEfaWetP0x2TSe1Uud
 zAgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

After an MP_FAIL, the infinite mapping is sent with the next data. If
the MPTCP socket falls back to TCP in the meantime, e.g. after having
received data without DSS, the size of the next skb is computed without
room for the DSS option, as no MPTCP options are sent after a fallback.
But this skb still carries the infinite mapping, with its DSS option:
its segments are then bigger than the MTU, and dropped, while the next
ones wait for them. The connection then stalls.

Keep room for the DSS option while the infinite mapping is still to be
sent, when computing the MSS. This room is only kept until the skb
carrying the infinite mapping is created, not until it is acked: an MSS
decrease in between, e.g. after a PMTU drop, is unlikely right after an
MP_FAIL, and this connection would then stall as with a PMTU black hole.

This issue has been found by Sashiko, while reviewing commit
b1be7850ce93 ("mptcp: send the infinite map in a single segment"), and
confirmed with a new Packetdrill test: an MP_FAIL is received before any
data, then data without DSS. Without this patch, the infinite mapping
was never sent:

  dss_infinite_map_after_fallback_server.pkt:27: error handling packet: Timed out waiting for packet

Fixes: 1e39e5a32ad7 ("mptcp: infinite mapping sending")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/options.c  | 6 ++++--
 net/mptcp/protocol.c | 4 ++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index bd9b2b73cad5..4643025c4c13 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -894,9 +894,11 @@ int mptcp_established_options(struct sock *sk, struct sk_buff *skb,
 	opts->suboptions = 0;
 
 	/* Force later mptcp_write_options(), but do not use any actual
-	 * option space.
+	 * option space, except for an infinite mapping still to be sent.
 	 */
-	if (unlikely(__mptcp_check_fallback(msk) && !mptcp_check_infinite_map(skb)))
+	if (unlikely(__mptcp_check_fallback(msk) &&
+		     !mptcp_check_infinite_map(skb) &&
+		     (skb || !subflow->send_infinite_map)))
 		return 0;
 
 	if (unlikely(skb && TCP_SKB_CB(skb)->tcp_flags & TCPHDR_RST)) {
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 2507e865e0f5..2ac132ea84cd 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1439,8 +1439,8 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	info->mss_now = tcp_send_mss(ssk, &info->size_goal, info->flags);
 	copy = info->size_goal;
 
-	/* After the fallback, the MSS no longer includes the DSS option of the
-	 * infinite mapping: send it in a single segment.
+	/* Once the infinite mapping is sent, the MSS no longer includes its DSS
+	 * option: send it in a single segment.
 	 */
 	if (unlikely(mptcp_subflow_ctx(ssk)->send_infinite_map &&
 		     !mptcp_subflow_ctx(ssk)->old_data_pending))

-- 
2.55.0

