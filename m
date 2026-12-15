Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353264;
	b=ZLxwXlZ7OKMehs7alc4n2684BmzXdfdju0On/Ol9qBBDVPHgyOgO1XgARPa7YOATP8A/
	 AY8Vm/o14PXl+qX/YUD1CJS/MwuofQVrjw18qGv6gWmpCN7JNEhfYQ0Yh+8YGVLE0niOx
	 8EXlItHXsRPzCzSNzva42gqoVIpvLLbjto4EinSIjKff83FjO6jSheayrL+XrTfNxu5TB
	 eJXpEMN3lG+jIwpI5zlYwmdbrB8dZlfzeQx7+d7XNNMr4BWbCxmYSwxVhGkaPOlzoL2b+
	 rWcVV9oT9ixBsUGflR1pVd28+ndOUKaC0f9hc9PyIyt+pGDOxfekEjy6jPZtMgrFzDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353264;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vPnjnbjJaZ00sy1Lrs6IXRe2iN7yWFvpGJB6Bjalv/I=;
	b=WGqKABPPrSdtcscVOZMMA1vlflF6HFKDoj0Zjp/DPqhrPEJwxKAtqqS6NfHnoOZaHVrH
	 q4YdD8/ceoEQq7ZtnNtmhwgfqsQoB1dAuLachnmz10tScS+LNIRjE0ekNw4nmj1dtYX45
	 sLayZmOZxZXidJ1gy9NwnjzEI/NLJMd1x0gl0ymJS1K9BRN8MP4dC4cXsd5tu0ekpJcPU
	 HI1kGj9ntXnVe6vA7l9GakTgmPqU5IoADBP7I5L1yokk1n8KBG/Yf7tXht5+5oX5wREEH
	 lDrXoiBF1gKsTOfczkAidasg17Ed42ytlAMbe8l22S30wdec96r+XXK+KCKcUukKaCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eaxFz/W5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB9A606A31D;
	Tue, 15 Dec 2026 16:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaxFz/W5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92B771F01569;
	Tue, 15 Dec 2026 16:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353264;
	bh=vPnjnbjJaZ00sy1Lrs6IXRe2iN7yWFvpGJB6Bjalv/I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eaxFz/W5hhhKeRa399GHp1zXUs6r1/goSel5SDcpyBvPSAFVgXLqMP7QpH1r7xZY/
	 l30eHdKuu8OUTM43NL4jQi7dfD1FmDhoYIAf9CgEDOVN9/bSNhEW9FqDLw71Bd+NO1
	 55HxJWDnZSMyMzSLMhn5IXQVUnUHu6XE0ISDLVc22vLqa8QOOuF3UIrHXInL+jDgOw
	 DJPOEWfMbFqW3IUG/E2hfm2wKpYVqU/87Wv6nnU4v+lwAmmuLIAYXlQTe01kPAllcX
	 bN6aGVoY4kDQIEQYbxoHA2Z13Lq6xC92nAKb7ln1o5/6CsfTrnORmB7hif4fMe4QWB
	 9DT0Yt7i3Wktw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 15 Dec 2026 17:47:06 +0100
Subject: [PATCH net 1/9] mptcp: options: avoid reading past short options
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
Message-Id: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-1-39063154cdfb@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2006; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=wxZjanMowbAZPA2sNDeMwRE3aJ1sCJXHmPwpU89uNTI=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIV81XCjZgi/rx+dc5uodd2r+lMihmhEa8uHlwnbb1f+
 fDxG3/iO0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACayu4nhv8vS9V0yk7rkp77p
 eFQz5dWpyIUsGzMYDHSnP3zNFyF3mIHhv8fhrG/ZEnfOK2rvPVfVa6h9e0fA552Tfwduemzx4KF
 RJzMA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

An MPTCP option contains at least the kind, the length, and the subtype.
With a shorter option, the subtype -- and for a DSS, the flags -- were
read from the next option, or after the TCP options, possibly past the
end of the packet.

These bytes only steered the parsing until the option got ignored due to
its size: no other consequences than reading outside the option. Still,
better to address it to silent harmless reports from KMSAN and other
tools, especially if a remote could trigger it.

This issue has been found by AI code review agents (Sashiko and
Clashiko), while reviewing a patch adding a counter for invalid options.
It has been confirmed by sending a SYN with a 2-byte MPTCP option
followed by a TFO one (1e 02 22 02), with the debug messages of the
MPTCP options parsing enabled:

  MPTCP: DSS
  MPTCP: data_fin=0 dsn64=0 use_map=0 ack64=1 use_ack=0

Fixes: eda7acddf808 ("mptcp: Handle MPTCP TCP options")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/options.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index d69f9af2e499..bd9b2b73cad5 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -24,13 +24,18 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 			       const unsigned char *ptr, int opsize,
 			       struct mptcp_options_received *mp_opt)
 {
-	u8 subtype = *ptr >> 4;
 	int expected_opsize;
 	u16 subopt;
+	u8 subtype;
 	u8 version;
 	u8 flags;
 	u8 i;
 
+	/* too short to contain the subtype */
+	if (opsize < 3)
+		return;
+
+	subtype = *ptr >> 4;
 	switch (subtype) {
 	case MPTCPOPT_MP_CAPABLE:
 		/* strict size checking */
@@ -178,6 +183,9 @@ static void mptcp_parse_option(const struct sk_buff *skb,
 					    OPTION_MPTCP_FAIL)) != 0)
 			break;
 
+		if (opsize < TCPOLEN_MPTCP_DSS_BASE)
+			break;
+
 		pr_debug("DSS\n");
 		ptr++;
 

-- 
2.55.0

