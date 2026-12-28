Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496481;
	b=FUw4LlGQwx8JQHux6B/GLID89jFIegBmmewhRDvwvsrTJedArCw8pL5A5YAEXAWRMvp4
	 j+v5iB75/GQ7css7lw567XUEHqQlEI8uKNrYIffxturr6KCSbDiI4qGMzQAwddmj6owxS
	 8true6DKSgODriIgOQjl4aIOlQRrSuLs/6b7M9dtbddsq6hcLwdaVmdOhTHvuW8d3o4ha
	 TFik3b8nn1OVxSazk2RvDv3x1l6cZ1dtgwIoNip0GTjAOdUrLNtYmMDmGjJbpstfsWq6q
	 DtfGQo56Ng2W1T4ajuIduSwUkxVZRI0eo0Wv2QHsCzAmV9Vs13VAKJVXHOGa4eiXlpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=iX6qmcLt+NHv0nD9R/ANMWkywkTGJ8ckwqgXE2wOv3I=;
	b=sIc8dww2b5V6YDDahtC14AhVSdixKsizFj9xcMZdu1n2449yA06aWpD1yjzmue/psvS5
	 0c1MBwWITM4MS15i+6WWICUuW5HGKrvxT3sHxU17etMX0s9A8qmddP/2+P/rGCPbF8QIX
	 KR7A7xkbiggQOv5UcuBiFdupeYLAGUm76zEpT/C04MTfw8gu5/o/UPIw2iamPl9blBDcW
	 JUzV/kIXMeEd63kyyAZBN0vF4rRNELzZhNf3tc9UitgSDunC8zj+zAOD3HSqW3O5NAFLZ
	 SsiXN7XC0xhb3B8A/zpAGy9j0iIeTNlJayQmfDBxXjlRKd+i0oZTUCqCmMRrxmvTlAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I2KzhK1M;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7637606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 22:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7637606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I2KzhK1M
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-926500e3e64so110634346d6.0
        for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 14:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798496480; x=1799101280; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iX6qmcLt+NHv0nD9R/ANMWkywkTGJ8ckwqgXE2wOv3I=;
        b=I2KzhK1MvHSCb4SetJ/AUi4bmEP+EHKxMcalu4QlLynBiqa7qwqzOJgGhuhJdZRGs3
         ETfn8jE8at3WpvE12uMed0WkhDZmq3CgwyCt5I4/H14poVob2A9DObNzml9+Z34Bc8mz
         LIGSP23ca5gZmmCKGNm2QM4lmgeS78OZHnBk8a9mWnvlKtkRkTUUWas9XK82RfpzGqDM
         Xcf9ilBlVENzEFQZ/Mu9P7SinNxv0hY0nL5SrarijxAUKLamZocCangHouAiz5GaUFKQ
         P1SC8OMTB0GfiylfDBLZhOW8i7o0mxiCpG43qYb2mafc30WEKLnc6tsPT3zDYMP6CEhm
         Y6jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496480; x=1799101280;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iX6qmcLt+NHv0nD9R/ANMWkywkTGJ8ckwqgXE2wOv3I=;
        b=VxFAtScNErkCZrvHwNNkx4HWcatJlvipd+XqiTEJ0GzLewaoMt4ExddAHWV9yQ3d33
         sacmYfhQ5BfDY8yI8NhmkrKa6roWHntwTO1F9TE2MJVI5y44QIGQ2dezxvgDndMfOlYw
         YB/KSnx8N4mmZPDMTMaKNdXs2lhUSrbYjdIpAL1gtbkFDwHgOVoK5kwcEyUR13nSKZAy
         j5eIZt9NeI8OdLYk8/h/IEmgdO57Y6jNssBZKPgCzO+Kcv1FP6dsHSkkpBT+HJ894f0s
         LzG9FkqkAwyelhrVxAM+52qyEDM+eC9QrQ88CkuTMe9gdQhk2VeIjgXnNQAmIvxuyd+S
         Co8A==
X-Forwarded-Encrypted: i=1; AL+hErGyXJl86J27VviwH/XjgWV+5oGN2RBkZq/US8Lga06R+sgTQ82Oy9yI2z8EGDaHT3Gc0ERM8g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFpoV/a3dAs51uUVWiTKkB7hmImCS2VXxL+xb2ufLanifAzpkIL
	N4OtFtfeXHvDWUv0ZXZ68aVv0puyTV2JaMp3HuUw18zeJdF2dw7kKImtoD/K0SUwpYpTmHJTiqj
	x+JAbItP+TA==
X-Received: from qtqk24.prod.google.com ([2002:ac8:4798:0:b0:560:6faa:7e0e])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:9010:b0:560:52f3:4892
 with SMTP id d75a77b69052e-5608f4c3dedmr292159421cf.26.1798496479395; Mon, 28
 Dec 2026 14:21:19 -0800 (PST)
Date: Mon, 28 Dec 2026 17:21:18 -0500
In-Reply-To: <20261225-auxclock_v3_netnext-v1-1-c90526c21bd4@intel.com>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com> <20261225-auxclock_v3_netnext-v1-1-c90526c21bd4@intel.com>
Message-ID: <willemb.270d08d528564@google.com>
Subject: Re: [PATCH RFC net-next 01/10] net: skbuff: Check skb_clone() result
 in __skb_tstamp_tx()
From: Willem de Bruijn <willemb@google.com>
To: Christopher S M Hall <christopher.s.hall@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, John Stultz <jstultz@google.com>, 
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jason Xing <kerneljasonxing@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	Geliang Tang <geliang@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Christopher S M Hall <christopher.s.hall@intel.com>
Content-Type: text/plain; charset="utf-8"

Christopher S M Hall wrote:
> In __skb_tstamp_tx(), skb_clone(orig_skb, GFP_ATOMIC) can return NULL
> under memory pressure. Commit 50749f2dd685 ("tcp/udp: Fix memleaks of
> sk and zerocopy skbs with TX timestamp.") added a call to
> skb_orphan_frags_rx() immediately after skb_clone(), ahead of the
> existing NULL check. Because skb_orphan_frags_rx() dereferences skb via
> skb_zcopy(), a failed clone triggers a NULL pointer dereference.
> 
> Check that skb is non-NULL before calling skb_orphan_frags_rx().

Are you sure? skb_zcopy handles a NULL pointer correctly, after which
skb_orphan_frags_rx returns 0;

> Fixes: 50749f2dd685 ("tcp/udp: Fix memleaks of sk and zerocopy skbs with TX timestamp.")
> Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
> ---
>  net/core/skbuff.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 5562950060c8..d1fb82f80bc1 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -6200,7 +6200,7 @@ void __skb_tstamp_tx(struct sk_buff *orig_skb,
>  	} else {
>  		skb = skb_clone(orig_skb, GFP_ATOMIC);
>  
> -		if (skb_orphan_frags_rx(skb, GFP_ATOMIC)) {
> +		if (skb && skb_orphan_frags_rx(skb, GFP_ATOMIC)) {
>  			kfree_skb(skb);
>  			return;
>  		}
> 
> -- 
> 2.34.1
> 


