Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797945100;
	b=oWvRCDZo/0CX26OguNNjMshtGx5tqdTzs08Vw97fOowYw8R/gw+uFDOgvqp3obMX0ng3
	 fdKy5gqMan8tJ0I8p3f9Bj8rk/jeNM7nMYLMZQsFdCTRvxC+s4zb3x7ONYhDjzKEJyTUt
	 9iP/f9R6oJMxOp9+aRmDONiMIoa+XUzkT0IaE+u29sbv00UGsIkg+6BnF+XlbbUC08+o1
	 /dBk9u+s8HHH3tw7xTd/F95NwFuWbrMjyAfy1GlYLwZ8f8rc4LmUs47/oKA3PonTcZhSV
	 PrSiVaRISdd3TwleprC4vaFdnXaapPFsSR43SQ/kCkoVNNMjv5x3TU5DyMQubc3se7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7lJMTKo55P+MVs3l186oMNJw3rkPBWBwXfs4zJey8SA=;
	b=ck6KR+d/ufMR1uNRJ3OW22R+q4YzWlcEgmjltIfiXeyHUptAzzKVv0l0/PJGeYbj95rr
	 G0YXG+tZq1mLsKKqivdaNHdjUADwEt3w0znRDxofdFQoGnsK4hI2ibsiW4jRS1WuavEGG
	 nSg3KPnZE/CAO4QxM0wA8wC3/rdhW4147yA+QECKqHBDXpnKBsrrK2lkVQZVAO/wJt+KA
	 1jNamnk9BDJKNv0UiLnG/KJzAnpn0kxGAxERC+jegIAPPJW7FlIZVFAOkaXlMtTql94Fv
	 1u1DJXBSxlb37bf8mAybclMHVqhotabGPU2IGG2Pv7c2/zdHLhveEqn4UgAZYuTe/lA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KF/v7WHN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0EDC606A333
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 13:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0EDC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KF/v7WHN
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso742353a12.2
        for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 05:11:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797945098; cv=none;
        d=google.com; s=arc-20260327;
        b=X9j46XVZ9B1tXcSOpkypZpTc2n4RHZsDDa/AgoxG05dsOpv9Yc5a/TQfAkSbHl12uD
         6mcHNrOmYmacaeEL/qCrQf23KROP31tFriqS/PXi8MwNy+q8C6+fPdDHkmw7T93lEJxW
         pY0kloQl0ITQGvr5NGbsmB7e2DtlMipQxgZBSNxWy+bldqFYkLdEvjeLIUfHwq44obOa
         lyaqfKAI6+WB18mMNBjI5nZMXz0OzfHIbdM5nDpz27GIHTMl8+TntJZ58F+pFXxdaJzT
         /M1FAxJoGvErgYohz5xstm94nE6LovdR/UHQX6dGaOeGZqYZ2OTnUwtNn612OeMWAGIO
         6w2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7lJMTKo55P+MVs3l186oMNJw3rkPBWBwXfs4zJey8SA=;
        fh=ur0VEeVtUpviw+7mNAMN84cUwLtGV8vhJhO1i8GWT4k=;
        b=kylur9bzPJXaYKfZqynJjrLU+aqFhiw/zTFk2hcn7ik0rajQqUJQQq7vC6BgD+VvLV
         +Xja5yHYOI0E/U7Ftc3mmDm8S1boswmFJJebbnqZ3iEoOPnJcHHbJ82tmqNQM7DNgXg2
         ZVjwBX5JCklsSnAR00CMo4FqkvCxePzvRfHV4vxN6xhkcz1t6PGQX9750aqM4r+Gj74A
         wxeZupgBjmeX6G7BeaFPS7bQIuzVfK4v6qg7OR1lfhr/+ZGgHEaEBuRrEMdJNPwQ4V7W
         ylYHetnZx3MGx4UriyfsauMYAGiHVlbOF+JbTpxDMzYL7Q5XG6YdQ59fmCvyYZqn9ROm
         /X4w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945098; x=1798549898; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7lJMTKo55P+MVs3l186oMNJw3rkPBWBwXfs4zJey8SA=;
        b=KF/v7WHNA3PsjztFolpHstnK4tqgayrL4tEh8clz9MYWdqqlumZGxuhCDheyVj2DyF
         1IjgKFhQqvXRqm7SY6o1QbyDOVrOOilfCfu0VzXygx/pDYpmGhUQc7Of4W3zTI0NMHFG
         m82PShlWRrLj4CF1z/PhSZk9nDN05Br+TDjMD9ZxEMQkPpO00nE9/D3p1QfbWdikJOED
         ljC8RVCucvi9y6yYGwB03wdGD0A+XtB+hDqsUtGBApR8ZAAt7rJDVeAqxaBRnXLjSjvm
         /jK9hKZrfGDkpEDJyfyi5xu5UGmdCmtz1r00zFoXfK24ptAkORVu/siOJd6EayZwy1H4
         Bctg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945098; x=1798549898;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7lJMTKo55P+MVs3l186oMNJw3rkPBWBwXfs4zJey8SA=;
        b=gfNgCqWaAqdc7krGjJzuaqOFJ+kpq6zigEbrYaKCmoupFs04yH+vBww2qw3U/4x8Qz
         /Te3nguXnYc0lh08SN2iG2feBTAg89TuEgRpvVRZn+LDs1P1/a1gHu3ds/LvPjHe7eoV
         h+m3S+M5V9CGEVvmL14tHQf60Vt3F0Yk+R12DwduM89Q0eBY8pcT/eWWk2JwI+4Xeypr
         CzOVi4/6eOv63StaqmakTtYTlXDsA2wixlsLBqJ+YzFi1r4aRchTR4yhXUN8hPkIf074
         stRuR/QKDbFqff0YffD+gEgX0JyIie+6LeFPQpSDbYYAuTZRA6VXk9N6Rp6PQSony8nv
         ya1g==
X-Forwarded-Encrypted: i=1; AL+hErF+oYeL9/jxqjb1mfIMVaEPy9Z+dixLWwtjI5/bJrtonQW7nNroaf76ADrq8x5edAHRZM6jVw==@lists.linux.dev
X-Gm-Message-State: AB4q+uF28JgTefxmOE73f/6jP0+W5O9niacNc/D+gqq6W0gobwTlXenj
	hr+EBeq5ml7pYYo79vzt0SXM4x7XrOydnIkbpys6pVNBKUQqZxbC4vOBVel3H8yIAtw5/SZJ0Ne
	7Os0DMDI9QKYh53cz1W3znGaNPsyhJ5k=
X-Gm-Gg: AZFdTZeenUk9vqyPpvkOTXEge9B4nXgFPreYtksKULR1Y2KEu89To1gy8j9skUzDsry
	Jl+qVnjcjeaBcsp7XFz2XmG23Q8npbSeY+e4GZOivpg9tgWbcXO7eGkcYTqCdR9hZVuktx8mFlD
	28hHlaLdBBnAF6bP2Gjg/Xesaq79pmq+jjMm0/YkenXrdcQqTJFGS5P5t999aoyYGmHwliWGoMr
	a8p8iN457lv4muegwJ61U5+qEXqXLk0dw1TVCq5YO5lIebRn0Jtz78VhtEaHyluPy1KAMKD/Cfl
	/1KgQdIBwdYGBuaFhcaFGcfZ7CarWIgfn1+sUyL5ImYsCPs6/iLhr/FSGgJwWNBY84JcOJJNzu4
	JFua6lACSgEz2WCJtpNHJE6SCZ3ty+80sYj7PARWNH1nTHyd0MFNSWGjQIwkxEFnVepgrUBBld8
	Y4OAmC
X-Received: by 2002:a05:6402:4594:b0:6d3:641d:c2a7 with SMTP id
 4fb4d7f45d1cf-6d3641dc3e2mr955353a12.5.1797945097860; Tue, 22 Dec 2026
 05:11:37 -0800 (PST)
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221210317.1610900-1-matthewmckeever767@gmail.com> <94b0581a-25b1-4d75-8a57-ada8a3ee391e@kernel.org>
In-Reply-To: <94b0581a-25b1-4d75-8a57-ada8a3ee391e@kernel.org>
From: Matt McKeever <matthewmckeever767@gmail.com>
Date: Tue, 22 Dec 2026 08:11:00 -0500
X-Gm-Features: Aa3M54rRvuFv1b7A34Bid0NmE6I3rcx-N-5BAngV48Mm2HQ-nxW6cbtGipzMfnI
Message-ID: <CAHemDTuQ5uDbC6_NjY6Zdb+99PtV+0u08uX98DBcfTT4oS9VCA@mail.gmail.com>
Subject: Re: [PATCH mptcp-net v2] mptcp: diag: do not dump a released subflow context
To: Matthieu Baerts <matttbe@kernel.org>
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, dcaratti@redhat.com, netdev@vger.kernel.org, 
	mptcp@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 4:39=E2=80=AFAM Matthieu Baerts <matttbe@kernel.org=
> wrote:
> Thank you for the v2: it looks good to me:
>
> Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
>
> @Matthew: Please next time decode the stacktrace using:
>
>   ./scripts/decode_stacktrace.sh
>
> Also, next time, please use 'net' prefix: mptcp-ne(x)t are only used
> when patches are only sent to the MPTCP ML (e.g. for new features or
> complex fixes), and not Netdev.

Thanks for the review, and for the notes. I'll include the discovery
details and a properly decoded stacktrace in the commit message,
and use the 'net' prefix next time.

Best,
Matt
