Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643660;
	b=DFKJSD46g3ijOEV3FP+hqSe/lvvcV5113du0WuzZkd3agspPmLSnfeWn7/aj5ayQfeBH
	 j4yYz+7Wu4sWmVPFxjuE7DOyaXuFLNjKuZprC5u2UK2ePcRWsteIVX9uWlrQzgaBs9yhn
	 MfvFNz47WUsiyhytW635WLd7TFJ86x7PolFqw81yV0qp8oz0U73wmS+aOdV+2awpJ0Kd1
	 g6oC6xD2Vb6UthblCnfTInN/tUpQwaz4YltB8IuUYB02sH7lTqp+TfdwBpfO3vU8G+AWB
	 QOYV/ZUsy564/hBShF8Yq5a2xUTg0ocfMl1z+/XIcVqJSt7NEKqGabTfQDcMcJUGNFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643660;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qVujbxHJm1f77si58+mrXYykyBaR823yARETdK7Ya4s=;
	b=CCBrpU50syHq2GKNvL4U3PMqbbfIBgcrmFufM5GYoOzpiisS2YDxLttoetFqDdfleltu
	 F3jdR0im887GcEOz4SbqgBwp4W+NfCseTuORWW5WLyIreHD//oDEGNOKSSZJejTSOUC7W
	 ru0DBrikg4SZlfmewRpJ6nc4oK0hPqintGVpPmCCOcw5gl/bT0e9x5sZ9tUxDBKE7Pnwc
	 vif7k7bPaH4n9pExG3vXLGRYjIYM4yItW4f19iuXB981Y+/nP2+/oC1+1h9sd48FpaW8u
	 17Vw00hdxqaxuE2qTLiQN8/kMYadW6evnDSdOp7elN2gvaFV77VVnYz03AZwuhQPUdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UPep9mSn;
	arc=none smtp.remote-ip=95.215.58.51
Received: from out-51.mta1.migadu.com (out-51.mta1.migadu.com [95.215.58.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E6D606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 15:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E6D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UPep9mSn
X-Envelope-To: mptcp@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Jy1rCqE+uxqk2fTOPW2POT1mReWzgtq+oV3Peyy4MC0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798643657; v=1; x=1799248457;
 b=UPep9mSni97QnohMs+7nj57zHT5WwUQCcR6eVz5VNkAHTBp4SZqd4oZ0zdWdOEfM4yep0+eK
 cG6HjzrIv3qYyZ4M/gLN0o1ar98KlwadtpLV2OZprn+T8kOqXqU4HjIs90cE/MHg4Z9LWWkWkpL
 AI0VOjYtawAlJYxtkWtsibjI=
X-Envelope-To: mptcp@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 2aebd738921d8d71;
	Wed, 30 Dec 2026 15:14:17 +0000
X-Mizu-Trace-ID: 2aebd738921d8d71
X-Migadu-Flow: FLOW_OUT
From: Gang Yan <gang.yan@linux.dev>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v2 3/3] mptcp: doc: describe scheduler pinning
Date: Wed, 30 Dec 2026 23:13:58 +0800
Message-ID: <20261230151358.573405-4-gang.yan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230151358.573405-1-gang.yan@linux.dev>
References: <20261230151358.573405-1-gang.yan@linux.dev>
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

From: Gang Yan <yangang@kylinos.cn>

Document the scheduler lifetime and replacement behavior.

Signed-off-by: Gang Yan <yangang@kylinos.cn>
---
 Documentation/networking/mptcp-sysctl.rst | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/networking/mptcp-sysctl.rst b/Documentation/networking/mptcp-sysctl.rst
index ca00253c8ae9..7560552b4d54 100644
--- a/Documentation/networking/mptcp-sysctl.rst
+++ b/Documentation/networking/mptcp-sysctl.rst
@@ -136,6 +136,11 @@ scheduler - STRING
 	Support for selection of different schedulers. This is a per-namespace
 	sysctl.
 
+	The selected scheduler is pinned by the network namespace. Unregistering
+	or replacing a BPF scheduler with the same name does not affect new
+	sockets until the sysctl is successfully rewritten or the namespace is
+	destroyed.
+
 	Default: "default"
 
 stale_loss_cnt - INTEGER
-- 
2.43.0

