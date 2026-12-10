Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872876;
	b=i1mbnEjfALRz6ObqEfpN+ytV57n7Ca5yYz4elouqDgXPfkpbDSA8NPEsf1YBlx6XSNYH
	 u3+0kiqnbA1swjw4XQI7si7EUYpywcdM5Byr8hzxOcjKaWzwcxWprgHUDeT9wl8DDc2lT
	 shI+lOdUfjXKGmnK+EyvCp9w51rSjJwYjR9fJGjZpeTYwhyeUGIXNdX5GWf4g6hCEVrgK
	 OgB1wEAxJvzYOaQrN6k0lyBWxpKjsZYpwuIE2yG91kB9Phc8vUSd6+RJD50UbFlSdEpNk
	 6MID7kgnMyTrhkm72DfJB1gucfiym0rupt7sM/343KE/97p62+VzmwUeNvWxI0buhoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872876;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UBN+701+7nRDP2n/eA56KyjLCgRPn7ba5bRDjTNi2KE=;
	b=R9dtW8Gsc+PzR90ePTJlzFJQHCVX60HKUgHst7ZERi56V5+H8HBCOCUFgKyBWfJA8Q5f
	 fiKlExDYTAVkm80q07T3Gu1sYqMRknHswv1EDyTyBBO9jGTcP/JKBPRFTjSB/zfzPcGBk
	 XDaUmZC2dTm7kiTyszWQsJA+TVpOADFnJRB4RgWvweIjp2xUV5CQljWF54j+IY3Qvg71E
	 GmeGtRb7ndsJEH8vraBjRllrtwIkRXnmCz6geG6F/FIxDxif7bsrIO4duIrgFA1Gtr8QK
	 OPJ7MhaYtyjamjq4owBU0kdQci+ME7MnMcemJCppZMHwI0NLZwGcfEppleaSiheUCyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyMRwppb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5624606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyMRwppb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 141C41F00A04
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872876;
	bh=UBN+701+7nRDP2n/eA56KyjLCgRPn7ba5bRDjTNi2KE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=HyMRwppbBiWDaIN0zmYiuZh4HXYUxcYQbVE7Y0mvsuMbCmIifuZjYgphm5ewLv5Vz
	 7SfgZPyFn2GuUm3eFDpjmI0OlFTlo6Tem7Ezxw0qNIo/IkNzWiP3RcP4MHUgkUkrBc
	 IIXlxU5Uh1ErKXniQaN2WC+j5hX4zrXJX2hlfb6NdXDfpRnicXy2vBxt44V1O3h/Hf
	 sMEyHizit66wNJm3auDq/me0CXm5t4K/Mt35+EeXO6GAwF9uaZUM5X3hXM2M95L7Si
	 m8lHJLq+uM7KBx5p9/3yDSIcr4/tdGtcEphNejTXpaDNTGtjKFT0pkd77GUqQlV9de
	 Eryk9rpV1cA/w==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v15 04/14] skbuff: avoid RMW on the zerocopy flag in msg_zerocopy_complete()
Date: Thu, 10 Dec 2026 11:20:57 +0800
Message-ID: <cd0650ac4fbc2f52363c480c497ca0f46da0fa4c.1796872674.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796872674.git.tanggeliang@kylinos.cn>
References: <cover.1796872674.git.tanggeliang@kylinos.cn>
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

msg_zerocopy_complete() updates the flag with a read-modify-write:
uarg_zc->zerocopy = uarg_zc->zerocopy & success. The success path
writes back the value just read.

MPTCP shares one ubuf_info across subflows. A sendmsg() fallback can
clear the flag under the msk socket lock while a completion runs in
softirq on another subflow without that lock. If the completion reads
1 before the clear and stores it back afterwards, the clear is lost
and the notification omits SO_EE_CODE_ZEROCOPY_COPIED even though
data was copied.

Only write the flag when !success. All writes after the ubuf is
published then store 0 and can not overwrite each other. No functional
change for TCP, UDP and vsock, where the socket lock already serializes
the flag updates.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/core/skbuff.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index c1f98b1421a3..cbadd34c0550 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -1906,7 +1906,8 @@ static void msg_zerocopy_complete(struct sk_buff *skb, struct ubuf_info *uarg,
 {
 	struct ubuf_info_msgzc *uarg_zc = uarg_to_msgzc(uarg);
 
-	uarg_zc->zerocopy = uarg_zc->zerocopy & success;
+	if (!success)
+		uarg_zc->zerocopy = 0;
 
 	if (refcount_dec_and_test(&uarg->refcnt))
 		__msg_zerocopy_callback(uarg_zc);
-- 
2.55.0

