Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176367;
	b=GPNmCcdtdXn3id9++CQ4xdm0nfBl/FlrWhC7UdQ0gLoMb5UzwXR/cPv4i5k1W6LO4NYR
	 baLrJnIsjeGRwkC8neNYTVsOosesWPPKWXPzvy2OkNdm+Rg+yR2ngdgPI3LLxm1VXYP/W
	 J9MyilSc3be/QUKXs89iDDI0jgC0ZDQfi4mcheZVEtNbylUVLQrkiJVAs3THofipcmDk+
	 FG3Z4S4izVEOBGtG2np+Yv/GbWDIwNaQ2w2pPXwIco2P3Z1m7fewMPT7fmKem3FQAQt3M
	 l3QEp8qGXvHhJfhJ4x4MVFPB9CWlj+NACWoVM988tkfKUz16fvP6lN77lKy7TB5rNqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176367;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=t5LdNUuuwiorJRkW8qxfQPiMG8SjtGK59xhAiVxkgcU=;
	b=ih5qvFDInwM9N6OaTruXjaqWwS9ul6sKHaHcLA3TqKIu4ynSutxUE9EzLvURQ6SFYr51
	 ZqYeMuB9sJr+ugB693ZA7swjJbbIcVy7rFBJex78LQwXZK5r/6RdaDgAYyDvoT35PDQWP
	 3cgVKsu4Ey02cjRX5DA7Ao3cV/mi2T2mK0tBPQ8D4FRiayTf2OJOJ2i/FKKQ5uefbzKgk
	 NpFWyssG+d0Y0WL8oj1VSPsA7DSqLIuHdEY2dHihdclRu8BJ96BBmnKxxt8+iDzlZnCgW
	 qJ3WvBSDk/SZuSwaOGgH4N11MDDMNRzpqS9IsOClsJYpd85EuK7buiOPf4QFyhAqqnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FVGpHO96;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB38606A322
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 05:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FB38606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FVGpHO96
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798176367; x=1829712367;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=t5LdNUuuwiorJRkW8qxfQPiMG8SjtGK59xhAiVxkgcU=;
  b=FVGpHO96GHMDSsAiIg7Qq0de92qfqQbZUXKEo09CEsPzdJiblejJ9Cel
   5Q2FRRmlpnZW2f3uTr6XiYe5qTML/Hy+gG3rdXdig3E//dDtQ5G18XoNn
   TB6YyZp6qZDwc6y0FnGk6ZyRRHEyjZm7kibIDyiuoVEGwJE/cGRPpPDWX
   YFzVRrngd+XonlaTSOLT7qAxiktQmvbuXKfNf7MciQLN+m7n8pjjegjix
   iJitB9FzJwgaWIGkrFKjqPg1szPJ6ax5qhq746VXMzUq4scfsGoKnovJf
   50Nf+nnaDlwS5+gaeumMKp2Ap+x0p5tOtg9ED8h2gH3QLIFLQfTlFOTVt
   Q==;
X-CSE-ConnectionGUID: aBwNmAx0S2WTdBTCEKRVMw==
X-CSE-MsgGUID: zJbDLPDCR3aCUbB2fr3Csg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7133977"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7133977"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 21:26:07 -0800
X-CSE-ConnectionGUID: +FU9Yn+fSnGxgV76rkB7IQ==
X-CSE-MsgGUID: hF876SjiRv2/WL28WSSElA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21324278"
Received: from timelab-spr11.jf.intel.com ([10.166.4.187])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 21:26:05 -0800
From: Christopher S M Hall <christopher.s.hall@intel.com>
Date: Fri, 25 Dec 2026 05:12:30 +0000
Subject: [PATCH RFC net-next 01/10] net: skbuff: Check skb_clone() result
 in __skb_tstamp_tx()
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
Message-Id: <20261225-auxclock_v3_netnext-v1-1-c90526c21bd4@intel.com>
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
In-Reply-To: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
 John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Jason Xing <kerneljasonxing@gmail.com>, 
 Andrew Lunn <andrew@lunn.ch>, Matthieu Baerts <matttbe@kernel.org>, 
 Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>, 
 netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Christopher S M Hall <christopher.s.hall@intel.com>
X-Mailer: b4 0.15.2

In __skb_tstamp_tx(), skb_clone(orig_skb, GFP_ATOMIC) can return NULL
under memory pressure. Commit 50749f2dd685 ("tcp/udp: Fix memleaks of
sk and zerocopy skbs with TX timestamp.") added a call to
skb_orphan_frags_rx() immediately after skb_clone(), ahead of the
existing NULL check. Because skb_orphan_frags_rx() dereferences skb via
skb_zcopy(), a failed clone triggers a NULL pointer dereference.

Check that skb is non-NULL before calling skb_orphan_frags_rx().

Fixes: 50749f2dd685 ("tcp/udp: Fix memleaks of sk and zerocopy skbs with TX timestamp.")
Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
---
 net/core/skbuff.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 5562950060c8..d1fb82f80bc1 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6200,7 +6200,7 @@ void __skb_tstamp_tx(struct sk_buff *orig_skb,
 	} else {
 		skb = skb_clone(orig_skb, GFP_ATOMIC);
 
-		if (skb_orphan_frags_rx(skb, GFP_ATOMIC)) {
+		if (skb && skb_orphan_frags_rx(skb, GFP_ATOMIC)) {
 			kfree_skb(skb);
 			return;
 		}

-- 
2.34.1

