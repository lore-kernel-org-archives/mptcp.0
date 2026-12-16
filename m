Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797385335;
	b=SI9CVCJCmFXzpFGMaMxM2tEqYAySUw2LgfJqyoKIMV8gMLkJ4aBAj0BW6NTsQQJaqbnk
	 IkTlBAY2UjNZxxQw0a6PBW+FAzLbxwBVBLUU7AMLF+RdTYQamFXVrrB1lJZW/EuzDHVLs
	 oFXj3zqp9eSWDj9hx8p51ncEeJMA+otcOUgMRLcEWZc29quXdakSriBNYvnS2AS35gOEy
	 o2EGEO9DcMk2Av3mwgjb6iczpdo7BcmsNhmjIYaMIGkIRNhAeMSPI+AP9Vrb6Xg4oYKPJ
	 gvzv0toQwfFKk4slWbeFdt0SvNth4FwkmV+NT5wMsZdU0j92G0rYc6oF5Ok/6kVpV5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YLcHq9sYkHZ2Q1IRv45rRtKRazgrMI48y9HPLMcpnbA=;
	b=KdinivfQqm23ZsKHGOwM0cs4yUIViU0oGsG8KOp6kNFBBovB0GH6PrYENcocBEB+BKE6
	 cdl5x3k5iYCFYRc08d6ItMBQN9qAsGQyWYybrTGfAIlg0o4ZN4mzBXylWdUWzI9j4MiLo
	 jGNXuQvO6omjWeE1hNWvcTHLimmC0u6x7aPjTx5o6WGJMENEwW0DvksMmK+YpzYmsQChx
	 Wm6FDaVx8wRsbm42bGW70mMOM2NcMcjEYjLh6CxLCeW4jkkTucq5TthSJqEJseGvmSOAw
	 BDuNwZbOtxAKo+HPosZ/q5KkYvy64DNoD43A83H34DVLLEIKfIHyg0rAXAfLaNx3b9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KhE6KQpn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01658606A6A4
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 01:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01658606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KhE6KQpn
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1564622c88.0
        for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 17:42:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797385328; cv=none;
        d=google.com; s=arc-20260327;
        b=FjRFp++6SN/y7UzLev/Bl0foedfHHG8YW95ZGeriXigGZEaipCaYd+6WaV2xTbAvNf
         +4Y024Pniec6Wf5Ixww2vDGGS++9SDO8rYzI0FbxJkSV2e7dTSH+DDgujT7+eTmzGQm/
         yNeZ2KRWgMQlmnV71iPUHSfS6+QDx/cWXWyvpUS9QtG+AP7Eb66IuvrRCEFLBCELTkPZ
         bFde1v8bthMix2zN5aK8aytI8p6U/iuklnHDzz6BAcpOvuRWr90XIdVVjcRgdjI6Qc95
         a7AKB9HPU9xIKJukvoky1oMaPsYG7Lhd1+BogKJfLnCZSgr2fzXzUy8rnFUuh+Iz7QD4
         HIUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YLcHq9sYkHZ2Q1IRv45rRtKRazgrMI48y9HPLMcpnbA=;
        fh=Hxdtz/UmH+hlWaBdlgVsxdreCxcpYQQN24mnyXgG53c=;
        b=WUE6Bz7cva3P7COM9jgvI313A9jp+vsEcwz6QKUYQwjsk4cKaNMFQ8fT+2s1Qzqxdn
         /ZhtOUmynQ9Whhi7GjjycF5bkfcA85qlYA2e93pPQzzsDvdoHsuRBZeBfMmDGXPt5dTQ
         /7U0SMOCV9AQ/E9uj2n9L9atKw7FRPuTE0YYosDSigB7/vTCuQCbNiC+MPBIuMNmhP+M
         XQTsqUJs9zb0XI4SBc43ztAo6NcUt+3OKztJk5jRrCJ/YMv/FBdDFzpwyxqQ7BmfNbfv
         gRaqeN0s3YQFe7SpXwfSLkllB3cNEDqt/TLdJhuk31kSirCq4SA6b57t8XjUnpMqP1fc
         KYcw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797385328; x=1797990128; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YLcHq9sYkHZ2Q1IRv45rRtKRazgrMI48y9HPLMcpnbA=;
        b=KhE6KQpnB3Gi83hRiReYnTzQlfh5qH4uWrXI3B6feJTzyVKMAV5VpURWvNLZXZAVfO
         0xWp/HkMVwzbLFVK+T40gfhOsch/GHXjWTUqg/6lkDWG9X3Nms+lBuBNOruc3UXeOSKU
         uadpvxsz0AuTcpzv2AVMrnccNtkCXbMPE+uAYh+ASPIjNt+u0oOyZ/4YLIp6c5wNP/hE
         68Tncqk+V+cGGClEIpNwidZhZ5hvFF3k9oZhlsb3xUxiOCzshq93R5pcxEQEIO9yeBVS
         wz8psz3+xiV2Av/OA+TaM/tP4XACv5AoZ+TlF2uiVxvPoJ5l8AIGbFvehz6qEJ6zj+Nt
         BO8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385328; x=1797990128;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YLcHq9sYkHZ2Q1IRv45rRtKRazgrMI48y9HPLMcpnbA=;
        b=K6jW6mO3JO6/gDE7D1MDzciJZ5hH1hV+AmU1XWZEYPBfXz9h/02zuuNvFoGxGZELKI
         tlCB+5ZnSBARL0MRP2S2xZ09CJ8pq1bv4hIaTDtXwvdcHj2e5AR4AYwiHcj3FxgQQHPR
         mxnmGsh3/qYCweyVOm2ERruAyW2lZGiVzSNm2tOS6YjgavATKrXYGG8blTUNzlHa3odm
         rJGb1kLDESqCpDBhMtWN0WzJKWvoNVZNfID69KDTmXCfVr8T9f6VoK7NFF3ib5omfP3k
         Yt4sxJwPVefNLIjgBBWPIgAfZ1SEytoFNhYClNDuUnJyXNdVyr9oX/Qd15lHE2R00I8j
         UW3Q==
X-Forwarded-Encrypted: i=1; AL+hErFrWHpG2OMQrnOSRca58qe4nCX3PpffDwImpOse8pUavRRKVLJAdxnyRAyR+21VPKUE7VxHhw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFuu6dDJY+Yue0eETuMmFSwycWgZZ/g8lxSuT1QP8W3JCbbBNLJ
	kf/DjJFxrcT8vFkPR8MRQ2Y5BNFpdQFN5ZGmjmVMQZSSbliVEu28ppgtAHOa1uSMnS6hWmGaaME
	awtQ8tDihwH3wM68Azs0lFaszuh9x0QGqQau+C13X
X-Gm-Gg: AZFdTZcKBAqQ7sK4R4eJdYRQjTwoVNTQ2u95r98XxjPvzh7vl5B/V+NFyBZuFxDl8J6
	2V+v3ss5nYNWeVqh+4zSHvx4SUZMi5gsNykdVYnExIy5AvqrXYocFMMn/yPX9fsSIQ3veA0H7xW
	7QCdPuwaIfb6ngvnlg49iDaVBlVvSq75iJU5hfNWu4VGnMi9Thon97bQao5cG9l8j49TD9K9D/7
	+YTTbRcPIskasSWCKIXvVjMKkw22zwQJAxzLH7GnoSAjVdMrmg5AWINSilyHQgF+iTwuoFAbaVT
	Ou7U9pIFah/2efADmU/ttJ5Nv6fOz4tZ694aFVFPF15gOtoBok6CHOh1gkMiHi+q5wCpA61YKGI
	RTQ9QWnmtPYXiMdzRbpjZLmEHXN3QOVQ18KGsULt3C0MLBTaWLmoKhiRQ2Of9vUtthXa9lUiCIf
	QcrWY0/zhV7ZVxLbcRPfTt1Ue49uARf6+0XzH35QvouEM9MsgzzYTNqfOBtN/v4C/6k+huKSYsU
	r0o48rw9bcg34lmd9w+PDQ2UMIA7vA=
X-Received: by 2002:a05:701a:cb8d:10b0:1b6:1ee8:4460 with SMTP id
 a92af1059eb24-1b8eaf7073dmr617477c88.9.1797385327151; Tue, 15 Dec 2026
 17:42:07 -0800 (PST)
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207171102.3101477-1-bestswngs@gmail.com> <179683635216.3148.3502435503695202801@kernel.org>
 <willemb.2173878dbfddf@google.com> <CANgPUi19__NT_bkjWhDvHEcoxyNSf3529uoMjAGEdp9iW7bOCQ@mail.gmail.com>
In-Reply-To: <CANgPUi19__NT_bkjWhDvHEcoxyNSf3529uoMjAGEdp9iW7bOCQ@mail.gmail.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Tue, 15 Dec 2026 17:41:55 -0800
X-Gm-Features: Aa3M54qQ-srwkFBuypkbOQ0ktK3lHbXT7DawZpwg2XpklE34VbQ4U2cRbO4n2F0
Message-ID: <CAAVpQUC_7Rcv+B5Z46aa-T+DB0ZhXcXM=fyv3U-aRTJmX8ws2Q@mail.gmail.com>
Subject: Re: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
To: Weiming Shi <bestswngs@gmail.com>
Cc: Willem de Bruijn <willemb@google.com>, netdev-bot+sashiko@kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	ncardwell@google.com, matttbe@kernel.org, martineau@kernel.org, 
	geliang@kernel.org, marcelo.leitner@gmail.com, lucien.xin@gmail.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev, linux-sctp@vger.kernel.org, 
	bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 8:35=E2=80=AFPM Weiming Shi <bestswngs@gmail.com> w=
rote:
>
> On Tue, Dec 15, 2026 at 10:02=E2=80=AFAM Willem de Bruijn <willemb@google=
.com> wrote:
> >
> > netdev-bot+sashiko@ wrote:
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue(s) to consider.
> > >
> > > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> > >
> > > If you believe none of the issues are legitimate, please reply to eac=
h
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patc=
hwork
> > > know by including "pw-bot: cr" as a separate line at the end of your =
reply
> > > (one such reply per series is enough).
> > >
> > > - [High] The patch moves only the lsm/sk_clone_security call site.
> > >
> > > --
> > >
> > > net: move security_sk_clone() out of sock_copy()
> > >
> > > This patch takes the security_sk_clone() call out of sock_copy(). The
> > > call now happens once the new socket is initialized, in
> > > inet_csk_clone_lock(), mptcp_sk_clone_init() and sctp_clone_sock(). T=
he
> > > goal is to stop a BPF LSM program from creating sk storage on a
> > > half-initialized clone, because sk_clone() later orphans that storage=
.
> > >
> > > > diff --git a/net/core/sock.c b/net/core/sock.c
> > > > index 5ed63d2d8976f..71096e2700317 100644
> > > > --- a/net/core/sock.c
> > > > +++ b/net/core/sock.c
> > > > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const=
 struct sock *osk)
> > > >
> > > >  #ifdef CONFIG_SECURITY_NETWORK
> > > >     nsk->sk_security =3D sptr;
> > > > -   security_sk_clone(osk, nsk);
> > > >  #endif
> > > >  }
> > >
> > > [Severity: High]
> > > This moves the sk_clone_security hook. Can the same use-after-free st=
ill
> > > be reached through lsm/sk_alloc_security on the clone path?
> >
> > Please respond to or address the sashiko finding.
>
> Sorry for the late reply.
>
> In v2, Kuniyuki suggested dropping the sk_prot_alloc() changes and
> blocking bpf_sk_storage_get() from those hooks in the verifier instead:
> https://lore.kernel.org/netdev/CAAVpQUDdvhwZDaji2e8HgeBzC9Gwp0Gjs0g0nPjhp=
UkFV0=3D1QQ@mail.gmail.com/

Sorry, but I meant to forbid both _clone() and _alloc() hook"s" ;)

Since sk_storage_get() has never worked on the hooks, no reason
to support it unless there arises a real use case.

>
> sk_alloc_security and sk_free_security are already in
> untrusted_lsm_hooks in kernel/bpf/bpf_lsm.c, so we can reject
> bpf_sk_storage_get/delete for untrusted LSM hooks in
> bpf_lsm_func_proto().  I can send a separate patch to bpf if needed.
>
> Thanks,
> Weiming Shi
